//
//  ContentView.swift
//  AVRecordAndSwiftUI
//
//  Created by kokome maxkit on 2025/8/7.
//

import SwiftUI
import AVKit

struct ContentView: View {
    var body: some View {
        AudioRecorderView()
            .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
