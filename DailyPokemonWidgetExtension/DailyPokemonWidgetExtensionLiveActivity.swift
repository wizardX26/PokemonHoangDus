//
//  DailyPokemonWidgetExtensionLiveActivity.swift
//  DailyPokemonWidgetExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct DailyPokemonWidgetExtensionAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct DailyPokemonWidgetExtensionLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: DailyPokemonWidgetExtensionAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension DailyPokemonWidgetExtensionAttributes {
    fileprivate static var preview: DailyPokemonWidgetExtensionAttributes {
        DailyPokemonWidgetExtensionAttributes(name: "World")
    }
}

extension DailyPokemonWidgetExtensionAttributes.ContentState {
    fileprivate static var smiley: DailyPokemonWidgetExtensionAttributes.ContentState {
        DailyPokemonWidgetExtensionAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: DailyPokemonWidgetExtensionAttributes.ContentState {
         DailyPokemonWidgetExtensionAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: DailyPokemonWidgetExtensionAttributes.preview) {
   DailyPokemonWidgetExtensionLiveActivity()
} contentStates: {
    DailyPokemonWidgetExtensionAttributes.ContentState.smiley
    DailyPokemonWidgetExtensionAttributes.ContentState.starEyes
}
