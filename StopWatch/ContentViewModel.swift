//
//  ContentViewModel.swift
//  StopWatch
//
//  Created by Michael Feely on 09/02/2026.
//

import Foundation
import Combine
final class ContentViewModel: ObservableObject {
    @Published var time: String = "00:00:00"
    @Published var isRunning: Bool = false
    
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
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {[weak self] _ in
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

    
    func stop() {
        guard let startDate else { return }

        // Save elapsed time so far
        elapsedSeconds += Int(Date().timeIntervalSince(startDate))

        timer?.invalidate()
        timer = nil
        self.startDate = nil
        isRunning = false
    }
    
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
