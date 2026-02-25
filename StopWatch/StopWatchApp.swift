//
//  StopWatchApp.swift
//  StopWatch
//
//  Created by Michael Feely on 09/02/2026.
//

import SwiftUI

@main
struct StopWatchApp: App {
    var body: some Scene {
        WindowGroup {
            TimerView(viewModel: StopWatchViewModel())
        }
    }
}
