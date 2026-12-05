import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const websiteDir = path.resolve(__dirname, "..");
const repoRoot = path.resolve(websiteDir, "..");

const standaloneDir = path.join(websiteDir, ".next", "standalone");
const standaloneNextDir = path.join(standaloneDir, ".next");
const staticSrcDir = path.join(websiteDir, ".next", "static");
const publicSrcDir = path.join(websiteDir, "public");

const hostingPublicDir = path.join(repoRoot, "firebase_public");
const functionsBundleDir = path.join(repoRoot, "functions-web", "next-bundle");

if (!fs.existsSync(standaloneNextDir)) {
  throw new Error(
    `Missing standalone build at ${standaloneNextDir}. Run "npm run build" in website/ first.`
  );
}

function resetDir(dir) {
  fs.rmSync(dir, { recursive: true, force: true });
  fs.mkdirSync(dir, { recursive: true });
}

function copyDir(src, dest) {
  if (!fs.existsSync(src)) return;
  fs.cpSync(src, dest, { recursive: true, force: true });
}

// 1. Prepare Firebase Hosting static public directory
resetDir(hostingPublicDir);
copyDir(publicSrcDir, hostingPublicDir);
copyDir(staticSrcDir, path.join(hostingPublicDir, "_next", "static"));
const accidentalIndex = path.join(hostingPublicDir, "index.html");
if (fs.existsSync(accidentalIndex)) {
  fs.rmSync(accidentalIndex, { force: true });
}
const builtRobotsPath = path.join(
  websiteDir,
  ".next",
  "server",
  "app",
  "robots.txt.body"
);
if (fs.existsSync(builtRobotsPath)) {
  fs.copyFileSync(builtRobotsPath, path.join(hostingPublicDir, "robots.txt"));
}

// 2. Prepare Cloud Functions Next.js standalone bundle (no Windows node_modules)
resetDir(functionsBundleDir);
copyDir(standaloneNextDir, path.join(functionsBundleDir, ".next"));
copyDir(staticSrcDir, path.join(functionsBundleDir, ".next", "static"));
copyDir(publicSrcDir, path.join(functionsBundleDir, "public"));

// 3. Sanitize Windows build paths inside required-server-files.json and emit clean next-config.json
const requiredFilesPath = path.join(
  functionsBundleDir,
  ".next",
  "required-server-files.json"
);
if (fs.existsSync(requiredFilesPath)) {
  const reqFiles = JSON.parse(fs.readFileSync(requiredFilesPath, "utf8"));
  reqFiles.appDir = ".";
  if (reqFiles.config && typeof reqFiles.config === "object") {
    delete reqFiles.config.outputFileTracingRoot;
    delete reqFiles.config.repoRoot;
    delete reqFiles.config.turbopack;
  }
  fs.writeFileSync(requiredFilesPath, JSON.stringify(reqFiles), "utf8");
  fs.writeFileSync(
    path.join(functionsBundleDir, "next-config.json"),
    JSON.stringify(reqFiles.config || {}),
    "utf8"
  );
}

console.log(
  `Prepared Firebase Hosting assets (${hostingPublicDir}) and Functions SSR bundle (${functionsBundleDir}).`
);
