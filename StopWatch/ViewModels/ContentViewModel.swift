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
    private var accumulatedTime: Int = 0

    private let startDateKey = "startDate"
    private let accumulatedKey = "accumulatedTime"


    func start() {
        guard !isRunning else { return }
        
        startDate = Date()
        UserDefaults.standard.set(startDate, forKey: startDateKey)
        
        isRunning = true
        startTimer()
    }
    
    func reset() {
        timer?.invalidate()
        timer = nil
        
        startDate = nil
        accumulatedTime = 0
        isRunning = false
        time = "00:00:00"
        
        UserDefaults.standard.removeObject(forKey: startDateKey)
        UserDefaults.standard.removeObject(forKey: accumulatedKey)
    }

    func stop() {
        guard let startDate else { return }
        
        accumulatedTime += Int(Date().timeIntervalSince(startDate))
        
        UserDefaults.standard.set(accumulatedTime, forKey: accumulatedKey)
        UserDefaults.standard.removeObject(forKey: startDateKey)
        
        self.startDate = nil
        isRunning = false
        timer?.invalidate()
        timer = nil
        
        updateDisplay()
    }

    func restore() {
        accumulatedTime = UserDefaults.standard.integer(forKey: accumulatedKey)
        
        if let savedStartDate = UserDefaults.standard.object(forKey: startDateKey) as? Date {
            startDate = savedStartDate
            isRunning = true
            startTimer()
        } else {
            updateDisplay()
        }
    }

    func startTimer() {
            timer?.invalidate()

            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
                self?.updateDisplay()
            }
        }

    func updateDisplay() {
        var total = accumulatedTime

        if let startDate {
            total += Int(Date().timeIntervalSince(startDate))
        }

        time = formatTime(total)
    }

    
    func formatTime(_ seconds: Int) -> String{
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        return String(format: "%02d:%02d:%02d", h, m, s)

    }
    
}
