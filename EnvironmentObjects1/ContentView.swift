//
//  ContentView.swift
//  EnvironmentObjects1
//
//  Created by Bartosz Pabian on 21/08/2025.
//

import SwiftUI

class Counter: ObservableObject {
    @Published var counterValue: Int = 0
}

struct ContentView: View {
    @StateObject private var counter = Counter()
    
    var body: some View {
        TabView {
            CounterDisplayView()
                .tabItem { Label("Display", systemImage: "eye") }
            
            IncrementCounterView()
                .tabItem { Label("Increment", systemImage: "plus.circle") }
            
            DecrementCounterView()
                .tabItem { Label("Decrement", systemImage: "minus.circle") }
        }
        .environmentObject(counter)
    }
}

struct CounterDisplayView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        VStack {
            Text("Counter Value: \(counter.counterValue)")
            .font(.largeTitle)
        }
        .padding()
    }
}

struct IncrementCounterView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button("Increment") {
            counter.counterValue += 1
        }
    }
}

struct DecrementCounterView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button("Decrement") {
            counter.counterValue -= 1
        }
    }
}

#Preview {
    ContentView()
}
