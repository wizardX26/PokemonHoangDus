//
//  ChoosePokemonWidgetExtensionBundle.swift
//  ChoosePokemonWidgetExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import WidgetKit
import SwiftUI

@main
struct ChoosePokemonWidgetExtensionBundle: WidgetBundle {
    var body: some Widget {
        ChoosePokemonWidgetExtension()
        ChoosePokemonWidgetExtensionControl()
        ChoosePokemonWidgetExtensionLiveActivity()
    }
}
