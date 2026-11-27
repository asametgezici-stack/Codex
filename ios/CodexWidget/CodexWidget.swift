import WidgetKit
import SwiftUI

struct CodexWidgetEntry: TimelineEntry {
    let date: Date
    let streak: Int
    let todayMinutes: Int
    let targetMinutes: Int
    let storyTitle: String
    let chapterTitle: String
    let progress: Int
    let deepLink: String
}

struct Provider: TimelineProvider {
    let appGroupId = "group.com.codex.story.official"

    func placeholder(in context: Context) -> CodexWidgetEntry {
        CodexWidgetEntry(
            date: Date(),
            streak: 7,
            todayMinutes: 18,
            targetMinutes: 25,
            storyTitle: "Gece Nöbeti",
            chapterTitle: "Bölüm 4: Fırtına Öncesi",
            progress: 45,
            deepLink: "codexapp://home"
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (CodexWidgetEntry) -> Void) {
        completion(getEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CodexWidgetEntry>) -> Void) {
        let entry = getEntry()
        // Refresh every 30 minutes
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private func getEntry() -> CodexWidgetEntry {
        let prefs = UserDefaults(suiteName: appGroupId)
        let streak = prefs?.integer(forKey: "streak") ?? 0
        let todayMinutes = prefs?.integer(forKey: "todayMinutes") ?? 0
        let targetMinutes = prefs?.integer(forKey: "targetMinutes") ?? 25
        let storyTitle = prefs?.string(forKey: "storyTitle") ?? "Codex"
        let chapterTitle = prefs?.string(forKey: "chapterTitle") ?? "Okumaya devam et"
        let progress = prefs?.integer(forKey: "progress") ?? 0
        let deepLink = prefs?.string(forKey: "deepLink") ?? "codexapp://home"

        return CodexWidgetEntry(
            date: Date(),
            streak: streak,
            todayMinutes: todayMinutes,
            targetMinutes: targetMinutes > 0 ? targetMinutes : 25,
            storyTitle: storyTitle.isEmpty ? "Codex" : storyTitle,
            chapterTitle: chapterTitle.isEmpty ? "Okumaya devam et" : chapterTitle,
            progress: progress,
            deepLink: deepLink
        )
    }
}

struct CodexWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        ZStack {
            Color(red: 0.10, green: 0.09, blue: 0.13)

            VStack(alignment: .leading, spacing: 8) {
                // Streak & Today Goal
                HStack {
                    HStack(spacing: 4) {
                        Text("🔥")
                            .font(.system(size: 13))
                        Text("\(entry.streak) Gün Serisi")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color.orange)
                    }

                    Spacer()

                    Text("\(entry.todayMinutes) / \(entry.targetMinutes) dk")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(Color.gray)
                }

                // Progress Bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.white.opacity(0.12))
                            .frame(height: 5)

                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.orange)
                            .frame(
                                width: geo.size.width * CGFloat(min(max(Double(entry.todayMinutes) / Double(entry.targetMinutes), 0.0), 1.0)),
                                height: 5
                            )
                    }
                }
                .frame(height: 5)

                Divider()
                    .background(Color.white.opacity(0.1))

                // Continue reading
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(entry.storyTitle)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.white)
                            .lineLimit(1)

                        Text(entry.chapterTitle)
                            .font(.system(size: 11))
                            .foregroundColor(Color.gray)
                            .lineLimit(1)
                    }

                    Spacer()

                    Text("Oku ›")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.orange)
                        .cornerRadius(8)
                }
            }
            .padding(14)
        }
        .widgetURL(URL(string: entry.deepLink))
    }
}

@main
struct CodexWidgetBundle: WidgetBundle {
    var body: some Widget {
        CodexContinueWidget()
    }
}

struct CodexContinueWidget: Widget {
    let kind: String = "CodexContinueWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CodexWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Codex Okuma Serisi")
        .description("Günlük okuma serinizi ve kaldığınız bölümü ana ekranda takip edin.")
        .supportedFamilies([.systemMedium])
    }
}
