package com.codex.story.official

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import android.util.Log
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL

// MediaPipe LLM Inference
import com.google.mediapipe.tasks.genai.llminference.LlmInference
import com.google.mediapipe.tasks.genai.llminference.LlmInference.LlmInferenceOptions

/**
 * Codex AI Engine — On-device character intelligence.
 * Downloads the model on first use, then runs 100% offline.
 */
class LocalAiHandler(private val context: Context, private val messenger: io.flutter.plugin.common.BinaryMessenger) : MethodChannel.MethodCallHandler, io.flutter.plugin.common.EventChannel.StreamHandler {

    companion object {
        private const val TAG = "CodexAI"
        private const val MODEL_FILE_NAME = "codex_ai_gpu.bin"
        private const val LEGACY_MODEL_FILE_NAME = "gemma_gpu.tflite"
        private const val EVENT_CHANNEL_NAME = "com.codex.story.official/local_ai_stream"
        // Multiple mirrors for fast download — tried in order
        private val MODEL_MIRRORS = listOf(
            "https://hf-mirror.com/xianbao/mediapipe-gemma-2b-it/resolve/main/gemma_gpu.tflite",
            "https://huggingface.co/xianbao/mediapipe-gemma-2b-it/resolve/main/gemma_gpu.tflite"
        )
        private var MODEL_DOWNLOAD_URL = MODEL_MIRRORS[0]
    }

    private val scope = CoroutineScope(Dispatchers.IO + SupervisorJob())
    private var currentBackend: String = "none"
    private var isModelReady = false
    private var eventSink: io.flutter.plugin.common.EventChannel.EventSink? = null
    private var wakeLock: android.os.PowerManager.WakeLock? = null

    // MediaPipe LLM
    private var llmInference: LlmInference? = null

    init {
        val eventChannel = io.flutter.plugin.common.EventChannel(messenger, EVENT_CHANNEL_NAME)
        eventChannel.setStreamHandler(this)
    }

    private fun getResolvedModelFile(): File {
        val primary = File(context.filesDir, MODEL_FILE_NAME)
        if (primary.exists() && primary.length() > 2_000_000_000L) {
            return primary
        }
        val legacy = File(context.filesDir, LEGACY_MODEL_FILE_NAME)
        if (legacy.exists() && legacy.length() > 2_000_000_000L) {
            try {
                legacy.renameTo(primary)
                return primary
            } catch (_: Exception) {
                return legacy
            }
        }
        return primary
    }

    override fun onListen(arguments: Any?, events: io.flutter.plugin.common.EventChannel.EventSink?) {
        eventSink = events
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    // Character session
    private var systemPrompt: String = ""
    private var sessionLanguageCode: String = "tr"
    private val conversationHistory = mutableListOf<Pair<String, String>>()

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "checkAvailability" -> checkAvailability(result)
            "isModelDownloaded" -> isModelDownloaded(result)
            "downloadModel" -> downloadModel(result)
            "isDownloading" -> result.success(isCurrentlyDownloading)
            "cancelDownload" -> cancelDownload(result)
            "getDownloadProgress" -> getDownloadProgress(result)
            "initializeModel" -> initializeModel(result)
            "startSession" -> startSession(call, result)
            "sendMessage" -> sendMessage(call, result)
            "sendMessageStream" -> sendMessageStream(call, result)
            "summarizeText" -> summarizeText(call, result)
            "endSession" -> endSession(result)
            "getModelInfo" -> getModelInfo(result)
            else -> result.notImplemented()
        }
    }

    private fun summarizeText(call: MethodCall, result: MethodChannel.Result) {
        val text = call.argument<String>("text") ?: ""
        val language = call.argument<String>("language") ?: "tr"
        if (text.isBlank()) {
            result.success("")
            return
        }

        scope.launch {
            try {
                val inference = llmInference
                if (inference == null) {
                    withContext(Dispatchers.Main) {
                        result.error("MODEL_NOT_READY", "Codex AI modeli henüz yüklenmedi", null)
                    }
                    return@launch
                }

                val targetLocale = java.util.Locale(language.take(2).lowercase())
                val targetLang = targetLocale.getDisplayLanguage(java.util.Locale.ENGLISH)
                val prompt = buildString {
                    append("<start_of_turn>user\n")
                    if (language.startsWith("tr", ignoreCase = true)) {
                        append("Aşağıdaki hikaye metnini Türkçe olarak 2-3 cümle ile akıcı ve net bir şekilde özetle. Yanıtında SADECE Türkçe özeti ver, başka hiçbir açıklama yapma:\n\n")
                    } else {
                        append("Summarize the following story passage in 2-3 concise sentences in $targetLang ($language) language. Output ONLY the summary in $targetLang, with no extra commentary:\n\n")
                    }
                    append(text)
                    append("<end_of_turn>\n<start_of_turn>model\n")
                }

                val response = inference.generateResponse(prompt)
                val cleanResponse = response.trim().replace("<end_of_turn>", "").trim()

                withContext(Dispatchers.Main) {
                    result.success(cleanResponse)
                }
            } catch (e: Exception) {
                Log.e(TAG, "Summarization failed", e)
                withContext(Dispatchers.Main) {
                    result.error("SUMMARIZE_FAILED", e.message, null)
                }
            }
        }
    }

    // ─── Availability & Download ───

    private fun checkAvailability(result: MethodChannel.Result) {
        scope.launch {
            try {
                // Check 1: AICore (Gemini Nano) — Android 14+
                if (checkAiCoreAvailability()) {
                    currentBackend = "aicore"
                    withContext(Dispatchers.Main) {
                        result.success(mapOf("available" to true, "backend" to "aicore"))
                    }
                    return@launch
                }

                // Check 2: MediaPipe capable?
                val modelFile = getResolvedModelFile()
                val modelDownloaded = modelFile.exists() && modelFile.length() > 2_000_000_000L
                if (checkMediaPipeCapability() || modelDownloaded) {
                    currentBackend = "mediapipe"
                    withContext(Dispatchers.Main) {
                        result.success(mapOf("available" to true, "backend" to "mediapipe"))
                    }
                    return@launch
                }

                currentBackend = "none"
                withContext(Dispatchers.Main) {
                    result.success(mapOf("available" to false, "backend" to "none"))
                }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) {
                    result.error("CHECK_FAILED", e.message, null)
                }
            }
        }
    }

    private fun checkAiCoreAvailability(): Boolean {
        if (Build.VERSION.SDK_INT < 34) return false
        return try {
            context.packageManager.getPackageInfo("com.google.android.aicore", 0)
            true
        } catch (e: Exception) {
            false
        }
    }

    private fun checkMediaPipeCapability(): Boolean {
        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as android.app.ActivityManager
        val mi = android.app.ActivityManager.MemoryInfo()
        am.getMemoryInfo(mi)
        val ramGB = mi.totalMem / (1024.0 * 1024.0 * 1024.0)
        val is64 = Build.SUPPORTED_64_BIT_ABIS.isNotEmpty()
        val capable = is64 && ramGB >= 3.0
        Log.i(TAG, "Capability check: 64bit=$is64, RAM=${String.format(java.util.Locale.US, "%.1f", ramGB)}GB, capable=$capable")
        return capable
    }

    private fun isModelDownloaded(result: MethodChannel.Result) {
        val file = getResolvedModelFile()
        val downloaded = file.exists() && file.length() > 2_000_000_000L
        if (downloaded) {
            File(context.filesDir, "${MODEL_FILE_NAME}.tmp").delete()
            File(context.filesDir, "${LEGACY_MODEL_FILE_NAME}.tmp").delete()
        }
        Log.i(TAG, "Model check: exists=${file.exists()}, size=${file.length()}, valid=$downloaded")
        result.success(downloaded)
    }

    private var downloadProgress: Int = 0

    private fun getDownloadProgress(result: MethodChannel.Result) {
        result.success(downloadProgress)
    }

    @Volatile private var isCurrentlyDownloading = false
    @Volatile private var downloadCancelled = false
    private var currentDownloadJob: Job? = null
    private var currentOkHttpCall: okhttp3.Call? = null

    private fun cancelDownload(result: MethodChannel.Result) {
        downloadCancelled = true
        currentOkHttpCall?.cancel()
        currentDownloadJob?.cancel()
        isCurrentlyDownloading = false
        downloadProgress = 0

        try {
            if (wakeLock?.isHeld == true) wakeLock?.release()
        } catch (_: Exception) {}
        wakeLock = null

        // Delete temp files
        File(context.filesDir, "${MODEL_FILE_NAME}.tmp").delete()
        File(context.filesDir, "${LEGACY_MODEL_FILE_NAME}.tmp").delete()
        // Delete chunk files
        val chunkDir = File(context.filesDir, "codex_chunks")
        if (chunkDir.exists()) {
            chunkDir.listFiles()?.forEach { it.delete() }
            chunkDir.delete()
        }
        Log.i(TAG, "Download cancelled, all temp files deleted")
        result.success(true)
    }

    private fun checkStorageSpace(requiredBytes: Long): Boolean {
        val stat = android.os.StatFs(context.filesDir.path)
        val availableBytes = stat.availableBlocksLong * stat.blockSizeLong
        Log.i(TAG, "Storage check: required=${requiredBytes / (1024 * 1024)}MB, available=${availableBytes / (1024 * 1024)}MB")
        return availableBytes > requiredBytes
    }

    private fun downloadModel(result: MethodChannel.Result) {
        val targetFile = getResolvedModelFile()

        // Already downloaded?
        if (targetFile.exists() && targetFile.length() > 2_000_000_000L) {
            result.success(mapOf("success" to true, "path" to targetFile.absolutePath))
            return
        }

        // If already downloading, return success so Flutter re-attaches safely
        if (isCurrentlyDownloading) {
            result.success(mapOf("success" to true, "alreadyInProgress" to true))
            return
        }

        // Acquire WakeLock so download is NOT killed when screen turns off or user switches screens
        try {
            val pm = context.getSystemService(Context.POWER_SERVICE) as? android.os.PowerManager
            wakeLock = pm?.newWakeLock(android.os.PowerManager.PARTIAL_WAKE_LOCK, "Codex:LocalAiDownload")
            wakeLock?.acquire(45 * 60 * 1000L)
        } catch (e: Exception) {
            Log.w(TAG, "Could not acquire WakeLock: ${e.message}")
        }

        currentDownloadJob = scope.launch {
            isCurrentlyDownloading = true
            downloadCancelled = false
            val NUM_CHUNKS = 8
            try {
                downloadProgress = 0

                // Step 1: Find fastest working mirror
                val client = okhttp3.OkHttpClient.Builder()
                    .connectTimeout(15, java.util.concurrent.TimeUnit.SECONDS)
                    .readTimeout(10, java.util.concurrent.TimeUnit.MINUTES)
                    .followRedirects(true)
                    .build()

                var totalSize = -1L
                var acceptRanges: String? = null
                var mirrorError: String? = null

                for (mirror in MODEL_MIRRORS) {
                    try {
                        Log.i(TAG, "Checking mirror: $mirror")
                        val headRequest = okhttp3.Request.Builder()
                            .url(mirror)
                            .head()
                            .header("User-Agent", "Codex-Story-App/1.0")
                            .build()

                        val headCall = client.newCall(headRequest)
                        currentOkHttpCall = headCall
                        val headResponse = headCall.execute()

                        if (headResponse.isSuccessful) {
                            totalSize = headResponse.header("Content-Length")?.toLongOrNull() ?: -1L
                            acceptRanges = headResponse.header("Accept-Ranges")
                            MODEL_DOWNLOAD_URL = mirror
                            headResponse.close()
                            Log.i(TAG, "✅ Using mirror: $mirror (${totalSize / (1024 * 1024)} MB)")
                            break
                        } else {
                            mirrorError = "HTTP ${headResponse.code}"
                            headResponse.close()
                        }
                    } catch (e: Exception) {
                        mirrorError = e.message
                        Log.w(TAG, "Mirror failed: $mirror — ${e.message}")
                    }
                    if (downloadCancelled) throw kotlinx.coroutines.CancellationException("Cancelled")
                }

                if (totalSize <= 0) {
                    withContext(Dispatchers.Main) {
                        result.error("MIRROR_ERROR", "Tüm indirme kaynakları başarısız oldu: $mirrorError", null)
                    }
                    return@launch
                }

                // Check storage space (need ~2.6GB for file + 1GB safety buffer)
                if (!checkStorageSpace(totalSize + 1_000_000_000L)) {
                    withContext(Dispatchers.Main) {
                        result.error("LOW_STORAGE", 
                            String.format(java.util.Locale.US, "Yetersiz depolama alanı. En az %.1f GB boş alan gerekiyor.", totalSize / (1024.0 * 1024 * 1024)), null)
                    }
                    return@launch
                }

                if (downloadCancelled) throw kotlinx.coroutines.CancellationException("Cancelled")

                Log.i(TAG, "Model size: ${totalSize/(1024*1024)} MB, Accept-Ranges: $acceptRanges")

                // If server doesn't support ranges or size unknown → single connection
                if (totalSize <= 0 || acceptRanges == null || !acceptRanges.contains("bytes", ignoreCase = true)) {
                    Log.i(TAG, "Server doesn't support ranges, falling back to single connection")
                    singleConnectionDownload(client, targetFile, result)
                    return@launch
                }

                // Step 2: Split into chunks and download in parallel
                val chunkSize = totalSize / NUM_CHUNKS
                val chunkDir = File(context.filesDir, "codex_chunks")

                // If targetFile exists but is incomplete/corrupt, delete it
                if (targetFile.exists() && targetFile.length() < 2_000_000_000L) {
                    Log.i(TAG, "Deleting incomplete target model (${targetFile.length()/(1024*1024)} MB)")
                    targetFile.delete()
                }

                // Check size marker for resumption
                val markerFile = File(chunkDir, "target_size.marker")
                if (chunkDir.exists()) {
                    val prevSize = try { markerFile.readText().trim().toLong() } catch (e: Exception) { -1L }
                    if (prevSize != totalSize) {
                        Log.i(TAG, "New download size detected. Clearing old chunks.")
                        chunkDir.listFiles()?.forEach { it.delete() }
                    }
                }
                
                chunkDir.mkdirs()
                try { markerFile.writeText(totalSize.toString()) } catch (e: Exception) {}

                val chunkProgress = LongArray(NUM_CHUNKS) { 0L }
                val startTime = System.currentTimeMillis()

                val jobs = (0 until NUM_CHUNKS).map { i ->
                    val start = i * chunkSize
                    val end = if (i == NUM_CHUNKS - 1) totalSize - 1 else (i + 1) * chunkSize - 1
                    val chunkFile = File(chunkDir, "chunk_$i")
                    val expectedSize = end - start + 1

                    // Skip already completed chunks
                    if (chunkFile.exists() && chunkFile.length() == expectedSize) {
                        chunkProgress[i] = expectedSize
                        Log.i(TAG, "Chunk $i already complete: ${expectedSize/(1024*1024)} MB")
                        return@map null
                    }

                    async(Dispatchers.IO) {
                        try {
                            // Resume partial chunk
                            var chunkExisting = 0L
                            if (chunkFile.exists() && chunkFile.length() > 0) {
                                chunkExisting = chunkFile.length()
                            }
                            val actualStart = start + chunkExisting

                            val req = okhttp3.Request.Builder()
                                .url(MODEL_DOWNLOAD_URL)
                                .header("User-Agent", "Codex-Story-App/1.0 chunk/$i")
                                .header("Range", "bytes=$actualStart-$end")
                                .build()

                            val resp = client.newCall(req).execute()
                            if (!resp.isSuccessful && resp.code != 206) {
                                resp.close()
                                throw java.io.IOException("Chunk $i: HTTP ${resp.code}")
                            }

                            resp.body?.byteStream()?.use { input ->
                                java.io.FileOutputStream(chunkFile, chunkExisting > 0).buffered(524288).use { output ->
                                    val buffer = ByteArray(524288) // 512 KB buffer per chunk
                                    var read: Int
                                    chunkProgress[i] = chunkExisting

                                    while (input.read(buffer).also { read = it } != -1) {
                                        if (downloadCancelled) {
                                            resp.close()
                                            throw kotlinx.coroutines.CancellationException("Cancelled")
                                        }
                                        output.write(buffer, 0, read)
                                        chunkProgress[i] += read

                                        // Update global progress
                                        val totalDone = chunkProgress.sum()
                                        downloadProgress = ((totalDone * 100) / totalSize).toInt()
                                    }
                                }
                            }
                            resp.close()
                            Log.i(TAG, "Chunk $i done: ${chunkProgress[i]/(1024*1024)} MB")
                        } catch (e: Exception) {
                            if (downloadCancelled) throw e
                            Log.e(TAG, "Chunk $i failed: ${e.message}")
                            throw e
                        }
                    }
                }

                // Progress logger and stream emitter
                val logJob = launch {
                    var lastReported = -1
                    while (isActive && downloadProgress < 100) {
                        delay(1000)
                        if (downloadProgress != lastReported) {
                            lastReported = downloadProgress
                            withContext(Dispatchers.Main) {
                                eventSink?.success(mapOf("status" to "download_progress", "progress" to downloadProgress))
                            }
                        }
                    }
                }

                // Wait for all chunks
                jobs.filterNotNull().forEach { it.await() }
                logJob.cancel()

                if (downloadCancelled) throw kotlinx.coroutines.CancellationException("Cancelled")

                // Step 3: Merge chunks into final file (streaming to save space)
                Log.i(TAG, "Merging $NUM_CHUNKS chunks (streaming)...")
                downloadProgress = 99
                withContext(Dispatchers.Main) {
                    eventSink?.success(mapOf("status" to "download_progress", "progress" to 99))
                }
                java.io.FileOutputStream(targetFile).buffered(1048576).use { output ->
                    for (i in 0 until NUM_CHUNKS) {
                        val chunkFile = File(chunkDir, "chunk_$i")
                        if (chunkFile.exists()) {
                            chunkFile.inputStream().buffered(1048576).use { input ->
                                input.copyTo(output, 1048576)
                            }
                            // Delete chunk immediately to free up space
                            chunkFile.delete()
                        }
                    }
                }

                // Clean up chunks
                chunkDir.listFiles()?.forEach { it.delete() }
                chunkDir.delete()
                // Delete old temp files if exist
                File(context.filesDir, "${MODEL_FILE_NAME}.tmp").delete()
                File(context.filesDir, "${LEGACY_MODEL_FILE_NAME}.tmp").delete()

                downloadProgress = 100
                val totalSec = (System.currentTimeMillis() - startTime) / 1000.0
                val avgSpeed = (totalSize / (1024.0 * 1024.0)) / totalSec
                Log.i(TAG, "✅ Download complete: %.1f MB in %.0fs (avg %.1f MB/s)".format(
                    totalSize / (1024.0 * 1024.0), totalSec, avgSpeed))

                withContext(Dispatchers.Main) {
                    eventSink?.success(mapOf("status" to "download_progress", "progress" to 100))
                    eventSink?.success(mapOf("status" to "download_complete"))
                    result.success(mapOf("success" to true, "path" to targetFile.absolutePath))
                }
            } catch (e: Exception) {
                Log.e(TAG, "Download failed", e)
                downloadProgress = -1
                withContext(Dispatchers.Main) {
                    eventSink?.success(mapOf("status" to "download_error", "error" to (e.message ?: "Download failed")))
                    result.error("DOWNLOAD_FAILED", e.message, null)
                }
            } finally {
                try {
                    if (wakeLock?.isHeld == true) wakeLock?.release()
                } catch (_: Exception) {}
                wakeLock = null
                isCurrentlyDownloading = false
            }
        }
    }

    // Fallback: single connection download (when server doesn't support Range)
    private suspend fun singleConnectionDownload(client: okhttp3.OkHttpClient, targetFile: File, result: MethodChannel.Result) {
        val tempFile = File(context.filesDir, "${MODEL_FILE_NAME}.tmp")
        val request = okhttp3.Request.Builder()
            .url(MODEL_DOWNLOAD_URL)
            .header("User-Agent", "Codex-Story-App/1.0")
            .build()

        val call = client.newCall(request)
        currentOkHttpCall = call
        val response = call.execute()

        if (!response.isSuccessful) throw java.io.IOException("HTTP ${response.code}")

        val body = response.body ?: throw java.io.IOException("Empty body")
        val totalSize = body.contentLength()

        body.byteStream().use { input ->
            java.io.FileOutputStream(tempFile).buffered(1048576).use { output ->
                val buffer = ByteArray(1048576)
                var downloaded = 0L
                var bytesRead: Int
                while (input.read(buffer).also { bytesRead = it } != -1) {
                    if (downloadCancelled) throw kotlinx.coroutines.CancellationException("Cancelled")
                    output.write(buffer, 0, bytesRead)
                    downloaded += bytesRead
                    if (totalSize > 0) downloadProgress = ((downloaded * 100) / totalSize).toInt()
                }
            }
        }
        response.close()
        tempFile.renameTo(targetFile)
        downloadProgress = 100
        withContext(Dispatchers.Main) {
            result.success(mapOf("success" to true, "path" to targetFile.absolutePath))
        }
    }

    // ─── Model Init ───

    private fun initializeModel(result: MethodChannel.Result) {
        scope.launch {
            try {
                Log.i(TAG, "initializeModel: currentBackend=$currentBackend")
                
                // If backend is 'none', let's try to detect it again now that the model might be here
                if (currentBackend == "none") {
                    val candidate = getResolvedModelFile()
                    if (candidate.exists() && candidate.length() > 2_000_000_000L) {
                        currentBackend = "mediapipe"
                        Log.i(TAG, "Backend forced to mediapipe (model exists)")
                    } else if (checkMediaPipeCapability()) {
                        currentBackend = "mediapipe"
                        Log.i(TAG, "Backend auto-switched to mediapipe")
                    }
                }

                when (currentBackend) {
                    "aicore" -> {
                        isModelReady = true
                        Log.i(TAG, "AICore ready")
                    }
                    "mediapipe" -> {
                        // Clear memory before heavy init
                        System.gc()
                        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                        val memInfo = ActivityManager.MemoryInfo()
                        am.getMemoryInfo(memInfo)
                        Log.i(TAG, "Pre-Init RAM: Avail=${memInfo.availMem / (1024 * 1024)}MB, Threshold=${memInfo.threshold / (1024 * 1024)}MB, LowMemory=${memInfo.lowMemory}")

                        val modelFile = getResolvedModelFile()
                        if (!modelFile.exists() || modelFile.length() < 2_000_000_000L) {
                            Log.e(TAG, "Init failed: Model file not found at ${modelFile.absolutePath}")
                            withContext(Dispatchers.Main) {
                                result.error("MODEL_NOT_FOUND",
                                    "Codex AI model dosyası bulunamadı. Lütfen önce indirin.", null)
                            }
                            return@launch
                        }

                        Log.i(TAG, "Loading MediaPipe LLM from: ${modelFile.absolutePath} (size: ${modelFile.length()})")
                        val options = LlmInferenceOptions.builder()
                            .setModelPath(modelFile.absolutePath)
                            .setMaxTokens(4096)
                            .build()

                        try {
                            llmInference = LlmInference.createFromOptions(context, options)
                            isModelReady = true
                            Log.i(TAG, "✅ Codex AI LLM loaded successfully")
                        } catch (e: Exception) {
                            val msg = e.message ?: ""
                            if (msg.contains("OpenCL", ignoreCase = true)) {
                                Log.w(TAG, "⚠️ GPU/OpenCL failed, trying CPU fallback...")
                                val cpuOptions = LlmInferenceOptions.builder()
                                    .setModelPath(modelFile.absolutePath)
                                    .setMaxTokens(4096)
                                    .setPreferredBackend(LlmInference.Backend.CPU)
                                    .build()
                                try {
                                    llmInference = LlmInference.createFromOptions(context, cpuOptions)
                                    isModelReady = true
                                    Log.i(TAG, "✅ Codex AI LLM loaded via CPU fallback")
                                } catch (e2: Exception) {
                                    Log.e(TAG, "❌ CPU fallback also failed", e2)
                                    throw IllegalStateException("Cihazınızda Codex AI modelini çalıştıramadık.\n\nSebep: Ekran kartı (GPU) ve işlemci (CPU) bu modeli başlatamadı.")
                                }
                            } else {
                                throw e
                            }
                        }
                    }
                    else -> {
                        Log.w(TAG, "Init failed: No capable backend found")
                        isModelReady = false
                    }
                }

                withContext(Dispatchers.Main) {
                    result.success(isModelReady)
                }
            } catch (e: Exception) {
                Log.e(TAG, "❌ Init failed with exception", e)
                isModelReady = false
                withContext(Dispatchers.Main) {
                    result.error("INIT_FAILED", e.message, null)
                }
            }
        }
    }

    // ─── Chat ───

    private fun startSession(call: MethodCall, result: MethodChannel.Result) {
        val charName = call.argument<String>("characterName") ?: "Karakter"
        val charDesc = (call.argument<String>("characterDescription") ?: "").take(300)
        val title = call.argument<String>("storyTitle") ?: ""
        val summary = (call.argument<String>("storySummary") ?: "").take(400)
        val glossary = (call.argument<String>("glossaryContext") ?: "").take(300)
        val chapters = call.argument<String>("chaptersContext") ?: ""
        val charAnalysis = (call.argument<String>("characterAnalysis") ?: "").take(300)
        
        // Convert language code (e.g. "tr") to target locale & names
        val langCode = call.argument<String>("deviceLanguage") ?: java.util.Locale.getDefault().language
        sessionLanguageCode = langCode.take(2).lowercase()
        val targetLocale = java.util.Locale(sessionLanguageCode)
        val deviceLang = targetLocale.getDisplayLanguage(java.util.Locale.ENGLISH)
        val nativeLang = targetLocale.getDisplayLanguage(targetLocale)

        val isTurkish = sessionLanguageCode == "tr"
        val truncatedChapters = if (chapters.length > 800) chapters.takeLast(800) else chapters

        systemPrompt = buildString {
            if (isTurkish) {
                append("Sen '$title' hikayesindeki '$charName' adlı karaktersin.\n")
                if (charDesc.isNotEmpty()) append("Karakter bilgisi: $charDesc\n")
                append("SADECE TÜRKÇE yanıt ver. Kesinlikle başka bir dil kullanma.\n")
                append("Sen bir yapay zeka olduğunu asla söyleme.\n\n")

                if (charAnalysis.isNotEmpty()) {
                    append("Karakter özelliklerin: $charAnalysis\n\n")
                }

                if (truncatedChapters.isNotEmpty()) {
                    append("Hatıraların:\n$truncatedChapters\n\n")
                }

                if (summary.isNotEmpty()) append("Hikaye özeti: $summary\n\n")
                if (glossary.isNotEmpty()) append("Dünya bilgisi: $glossary\n\n")

                append("Kurallar:\n")
                append("1. Karakter gibi konuş. Onun üslubunu ve duygularını kullan.\n")
                append("2. Kısa ve samimi cevaplar ver (1-3 cümle).\n")
                append("3. Duyguları *yıldız* içinde göster. Örnek: *gülümser*, *düşünür*\n")
                append("4. HER ZAMAN TÜRKÇE YAZI YAZ.\n\n")

                append("Örnek diyalog:\n")
                append("Kullanıcı: Selam!\n")
                append("$charName: *gülümser* Selam! Seni görmek güzel. Nasılsın?\n")
                append("Kullanıcı: Nasılsın?\n")
                append("$charName: İyiyim, teşekkürler. Sen nasılsın?\n")
            } else {
                append("You are '$charName' from '$title'.\n")
                if (charDesc.isNotEmpty()) append("Context: $charDesc\n")
                append("MANDATORY LANGUAGE RULE: You MUST speak and respond strictly in $deviceLang ($nativeLang). Under NO circumstances should you reply in English or another language unless the user asks for it.\n")
                append("Never admit to being an AI.\n\n")

                if (charAnalysis.isNotEmpty()) {
                    append("Traits: $charAnalysis\n\n")
                }

                if (truncatedChapters.isNotEmpty()) {
                    append("Memories:\n$truncatedChapters\n\n")
                }

                if (summary.isNotEmpty()) append("Summary: $summary\n\n")
                if (glossary.isNotEmpty()) append("World: $glossary\n\n")

                append("Rules:\n")
                append("1. Be the character. Use their tone, emotions, and manner of speech.\n")
                append("2. Keep replies concise (1-3 sentences).\n")
                append("3. Use *actions* for emotion.\n")
                append("4. ALWAYS REPLY IN $deviceLang ($nativeLang) ONLY.\n\n")
            }
        }

        conversationHistory.clear()
        result.success(true)
    }

    private fun sendMessage(call: MethodCall, result: MethodChannel.Result) {
        // Legacy method, redirects to stream but waits for full info (not recommended for speed)
        val message = call.argument<String>("message") ?: ""
        scope.launch {
            try {
                val prompt = buildPrompt(message)
                conversationHistory.add("user" to message)
                val response = generateWithMediaPipe(prompt)
                conversationHistory.add("assistant" to response)
                withContext(Dispatchers.Main) { result.success(response) }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) { result.error("GENERATE_FAILED", e.message, null) }
            }
        }
    }

    private fun sendMessageStream(call: MethodCall, result: MethodChannel.Result) {
        val message = call.argument<String>("message") ?: ""
        
        // Return success immediately to unblock
        result.success(true)

        scope.launch {
            try {
                val inference = llmInference
                if (inference == null) {
                    withContext(Dispatchers.Main) {
                        eventSink?.success(mapOf("status" to "error", "error" to "Model yüklenmedi"))
                    }
                    return@launch
                }

                val prompt = buildPrompt(message)
                conversationHistory.add("user" to message)

                var lastTextLength = 0
                val fullResponseBuilder = StringBuilder()

                // MediaPipe Async Generation
                try {
                    // Send "start" event
                    withContext(Dispatchers.Main) { eventSink?.success(mapOf("status" to "start")) }

                    inference.generateResponseAsync(prompt) { partialResponse, done ->
                         val currentText = partialResponse ?: ""
                         val delta = if (currentText.length > lastTextLength) {
                             currentText.substring(lastTextLength)
                         } else {
                             ""
                         }
                         lastTextLength = currentText.length
                         
                         if (delta.isNotEmpty()) {
                             fullResponseBuilder.append(delta)
                             scope.launch(Dispatchers.Main) {
                                 eventSink?.success(mapOf("status" to "chunk", "text" to delta))
                             }
                         }

                         if (done) {
                             val finalResponse = fullResponseBuilder.toString().trim()
                             if (finalResponse.isNotEmpty()) {
                                 conversationHistory.add("assistant" to finalResponse)
                             }
                             scope.launch(Dispatchers.Main) {
                                 eventSink?.success(mapOf("status" to "done", "text" to ""))
                             }
                         }
                    }
                } catch (e: Throwable) {
                     Log.e(TAG, "Streaming failed", e)
                     withContext(Dispatchers.Main) {
                         eventSink?.success(mapOf("status" to "error", "error" to (e.message ?: "Model hatası oluştu")))
                     }
                }
            } catch (e: Throwable) {
                Log.e(TAG, "Setup failed", e)
                withContext(Dispatchers.Main) {
                    eventSink?.success(mapOf("status" to "error", "error" to (e.message ?: "İşlem başlatılamadı")))
                }
            }
        }
    }

    // Helper to wrap callback-based async generation into a suspend function or just use it directly
    // Ideally we need to know when it finishes to save only the *full* response to history.
    // We will append to history in the 'done' callback.
    
    private fun generateWithMediaPipe(prompt: String): String {
        val inference = llmInference ?: return "Model henüz yüklenmedi."
        try {
            val response = inference.generateResponse(prompt)
            return response.trim().ifEmpty { "..." }
        } catch (e: Exception) {
             Log.e(TAG, "MediaPipe generating failed", e)
             return "Hata: ${e.message}"
        }
    }

    private fun generateWithAiCore(message: String): String {
        // AICore SDK henüz stable değil — gelecekte burada aktif olacak
        return "Bu cihazda AICore desteği yakında aktif olacak."
    }

    private fun buildPrompt(message: String): String {
        val sb = StringBuilder()
        val recent = conversationHistory.takeLast(6) // Last 3 turns user + model to keep prompt concise

        // Always start with system prompt in first user turn
        sb.append("<start_of_turn>user\n")
        sb.append(systemPrompt)
        
        val userGreeting: String
        val modelGreeting: String
        
        when (sessionLanguageCode) {
            "tr" -> {
                userGreeting = "Merhaba!"
                modelGreeting = "*gülümser* Merhaba! Seni görmek güzel. Nasılsın?"
            }
            "fr" -> {
                userGreeting = "Bonjour !"
                modelGreeting = "*sourit* Bonjour ! C'est un plaisir de te voir. Comment ça va ?"
            }
            "es" -> {
                userGreeting = "¡Hola!"
                modelGreeting = "*sonríe* ¡Hola! Es un placer verte. ¿Cómo estás?"
            }
            "de" -> {
                userGreeting = "Hallo!"
                modelGreeting = "*lächelt* Hallo! Schön, dich zu sehen. Wie geht es dir?"
            }
            "it" -> {
                userGreeting = "Ciao!"
                modelGreeting = "*sorride* Ciao! È un piacere vederti. Come stai?"
            }
            "pt" -> {
                userGreeting = "Olá!"
                modelGreeting = "*sorri* Olá! É bom ver você. Como vai?"
            }
            "ru" -> {
                userGreeting = "Привет!"
                modelGreeting = "*улыбается* Привет! Рад тебя видеть. Как дела?"
            }
            "ar" -> {
                userGreeting = "مرحبا!"
                modelGreeting = "*يبتسم* مرحبا! يسعدني رؤيتك. كيف حالك؟"
            }
            "ja" -> {
                userGreeting = "こんにちは！"
                modelGreeting = "*微笑みながら* こんにちは！会えて嬉しいよ。元気？"
            }
            "ko" -> {
                userGreeting = "안녕하세요!"
                modelGreeting = "*미소 지으며* 안녕하세요! 만나서 반가워요. 잘 지내셨어요?"
            }
            "zh" -> {
                userGreeting = "你好！"
                modelGreeting = "*微笑着* 你好！很高兴见到你。你最近怎么样？"
            }
            "hi" -> {
                userGreeting = "नमस्ते!"
                modelGreeting = "*मुस्कुराते हुए* नमस्ते! आपसे मिलकर अच्छा लगा। आप कैसे हैं?"
            }
            "id" -> {
                userGreeting = "Halo!"
                modelGreeting = "*tersenyum* Halo! Senang bertemu denganmu. Apa kabar?"
            }
            "nl" -> {
                userGreeting = "Hallo!"
                modelGreeting = "*glimlacht* Hallo! Fijn je te zien. Hoe gaat het met je?"
            }
            "pl" -> {
                userGreeting = "Cześć!"
                modelGreeting = "*uśmiecha się* Cześć! Miło cię widzieć. Jak się masz?"
            }
            "az" -> {
                userGreeting = "Salam!"
                modelGreeting = "*gülümsəyir* Salam! Səni görmək çox xoşdur. Necəsən?"
            }
            "uk" -> {
                userGreeting = "Привіт!"
                modelGreeting = "*посміхається* Привіт! Радий тебе бачити. Як справи?"
            }
            else -> {
                userGreeting = "Hello!"
                modelGreeting = "*smiles* Hello! It is nice to see you. How are you?"
            }
        }
        
        sb.append("\n\nUser: $userGreeting\n")
        sb.append("<end_of_turn>\n")
        sb.append("<start_of_turn>model\n")
        sb.append("$modelGreeting\n")
        sb.append("<end_of_turn>\n")

        // Conversation history
        for ((role, text) in recent) {
            if (role == "user") {
                sb.append("<start_of_turn>user\n")
                sb.append(text)
                sb.append("<end_of_turn>\n")
            } else {
                sb.append("<start_of_turn>model\n")
                sb.append(text)
                sb.append("<end_of_turn>\n")
            }
        }

        // Current message
        sb.append("<start_of_turn>user\n")
        sb.append(message)
        sb.append("<end_of_turn>\n")
        sb.append("<start_of_turn>model\n")

        val finalPrompt = sb.toString()
        Log.d(TAG, "=== PROMPT (${finalPrompt.length} chars) ===\n${finalPrompt.take(2000)}\n=== END PROMPT ===")
        return finalPrompt
    }

    private fun endSession(result: MethodChannel.Result) {
        conversationHistory.clear()
        systemPrompt = ""
        result.success(true)
    }

    private fun getModelInfo(result: MethodChannel.Result) {
        val name = when (currentBackend) {
            "aicore" -> "Codex AI (Pro)"
            "mediapipe" -> "Codex AI"
            else -> "Yüklenmedi"
        }
        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as android.app.ActivityManager
        val mi = android.app.ActivityManager.MemoryInfo()
        am.getMemoryInfo(mi)

        result.success(mapOf(
            "backend" to currentBackend,
            "model" to name,
            "isReady" to isModelReady,
            "deviceRam" to (mi.totalMem / (1024.0 * 1024.0 * 1024.0))
        ))
    }

    fun destroy() {
        try {
            if (wakeLock?.isHeld == true) wakeLock?.release()
        } catch (_: Exception) {}
        wakeLock = null
        llmInference?.close()
        llmInference = null
        scope.cancel()
    }
}
