//
//  IntentExtensionBundle.swift
//  IntentExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import WidgetKit
import SwiftUI

@main
struct IntentExtensionBundle: WidgetBundle {
    var body: some Widget {
        IntentExtension()
        IntentExtensionControl()
        IntentExtensionLiveActivity()
    }
}
