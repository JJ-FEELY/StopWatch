//
//  ContentViewModel.swift
//  StopWatch
//
//  Created by Michael Feely on 09/02/2026.
//

import Foundation
import Combine
final class TimerViewModel: ObservableObject {
    
    // View will react to these when then change
    @Published var time: String = "00:00:00"
    @Published var isRunning: Bool = false
    
    // View doesn't need these
    
    private var timer: Timer?
    private var startDate: Date?
    private var elapsedSeconds: Int = 0
    
    func startTimer() {
        if startDate == nil {
            startDate = Date()
            UserDefaults.standard.set(Date(), forKey: "startDate")
        }
        isRunning = true
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {[weak self] _ in // prevent retain cycle
            self?.updateTime()
        }
    }
    
    private func updateTime() {
        guard let startDate else { return }

        let currentRun = Int(Date().timeIntervalSince(startDate))
        let total = elapsedSeconds + currentRun

        time = formatTime(total)
    }
    
    func reset() {
        timer?.invalidate()
        timer = nil
        startDate = nil
        elapsedSeconds = 0
        time = "00:00:00"
        isRunning = false
    }

    // store how long the timer was running before it was stopped
    func stop() {
        guard let startDate else { return }

        // Save elapsed time so far
        elapsedSeconds += Int(Date().timeIntervalSince(startDate))

        timer?.invalidate()
        timer = nil
        self.startDate = nil
        isRunning = false
    }
    
    // from start time to now, allow for terminations
    func restore() {
        if let savedDate = UserDefaults.standard.object(forKey: "startDate") as? Date {
            startDate = savedDate
            startTimer()
        }
    }

    
    func formatTime(_ seconds: Int) -> String{
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        return String(format: "%02d:%02d:%02d", h, m, s)

    }
    
}
