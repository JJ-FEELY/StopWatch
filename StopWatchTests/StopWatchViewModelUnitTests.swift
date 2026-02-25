//
//  StopWatchViewModel.swift
//  StopWatch
//
//  Created by Michael Feely on 25/02/2026.
//

import XCTest
import Testing
@testable import StopWatch

struct StopWatchViewModelUnitTests {
    
    @Test
    func startSuccess() async throws {
        
        let viewModel = await StopWatchViewModel()
        
        await viewModel.start()
        
        #expect(viewModel.isRunning == true)
        #expect(viewModel.startDate != nil)
    }
    
    @Test
    func resetSuccess() async throws {
        
        let viewModel = await StopWatchViewModel()
        
        await viewModel.reset()
        
        #expect(viewModel.isRunning == false)
        #expect(viewModel.startDate == nil)
        #expect(viewModel.accumulatedTime == 0)
        #expect(viewModel.time == "00:00:00")
       
    }
    
    @Test
    func stopSuccess() async throws {
        
        let viewModel = await StopWatchViewModel()
        
        await viewModel.stop()
        
        #expect(viewModel.isRunning == false)
        #expect(viewModel.startDate == nil)
        #expect(viewModel.timer == nil )
       
    }
    
    @Test
    func restoreSuccess() async throws {
        
        let viewModel = await StopWatchViewModel()
        
        await viewModel.stop()
        
        #expect(viewModel.isRunning == false)
        #expect(viewModel.startDate == nil)
        #expect(viewModel.timer == nil )
       
    }
    
    @Test
    func startTimerSuccess() async throws {
        
        let viewModel = await StopWatchViewModel()
        
        await viewModel.startTimer()

        #expect(viewModel.timer != nil )
       
    }
    
}
