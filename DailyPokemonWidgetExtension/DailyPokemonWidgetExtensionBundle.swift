//
//  DailyPokemonWidgetExtensionBundle.swift
//  DailyPokemonWidgetExtension
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import WidgetKit
import SwiftUI

@main
struct DailyPokemonWidgetExtensionBundle: WidgetBundle {
    var body: some Widget {
        DailyPokemonWidgetExtension()
        DailyPokemonWidgetExtensionControl()
        DailyPokemonWidgetExtensionLiveActivity()
    }
}
