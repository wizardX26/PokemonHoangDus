//
//  IntentExtensionLiveActivity.swift
//  IntentExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct IntentExtensionAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct IntentExtensionLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: IntentExtensionAttributes.self) { context in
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

extension IntentExtensionAttributes {
    fileprivate static var preview: IntentExtensionAttributes {
        IntentExtensionAttributes(name: "World")
    }
}

extension IntentExtensionAttributes.ContentState {
    fileprivate static var smiley: IntentExtensionAttributes.ContentState {
        IntentExtensionAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: IntentExtensionAttributes.ContentState {
         IntentExtensionAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: IntentExtensionAttributes.preview) {
   IntentExtensionLiveActivity()
} contentStates: {
    IntentExtensionAttributes.ContentState.smiley
    IntentExtensionAttributes.ContentState.starEyes
}
