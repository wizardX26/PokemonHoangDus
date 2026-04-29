//
//  ChoosePokemonWidgetExtensionLiveActivity.swift
//  ChoosePokemonWidgetExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct ChoosePokemonWidgetExtensionAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct ChoosePokemonWidgetExtensionLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ChoosePokemonWidgetExtensionAttributes.self) { context in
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

extension ChoosePokemonWidgetExtensionAttributes {
    fileprivate static var preview: ChoosePokemonWidgetExtensionAttributes {
        ChoosePokemonWidgetExtensionAttributes(name: "World")
    }
}

extension ChoosePokemonWidgetExtensionAttributes.ContentState {
    fileprivate static var smiley: ChoosePokemonWidgetExtensionAttributes.ContentState {
        ChoosePokemonWidgetExtensionAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: ChoosePokemonWidgetExtensionAttributes.ContentState {
         ChoosePokemonWidgetExtensionAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: ChoosePokemonWidgetExtensionAttributes.preview) {
   ChoosePokemonWidgetExtensionLiveActivity()
} contentStates: {
    ChoosePokemonWidgetExtensionAttributes.ContentState.smiley
    ChoosePokemonWidgetExtensionAttributes.ContentState.starEyes
}
