//
//  AudioEngineView.swift
//  AVRecordAndSwiftUI
//
//  Created by kokome maxkit on 2025/8/8.
//

import SwiftUI
import AVKit

struct AudioEngineView: View {
    
    @State private var recording: Bool = false
    @State private var audioPCM: Data?
    
    var body: some View {
        NavigationStack {
        VStack {
            Button {
                
            } label: {
                ZStack {
//                    if recording {
//                        Circle()
//                            .stroke(Color.white, lineWidth: 5)
//                            .frame(width: 85, height: 85)
//                    }
//                    
                    Circle()
                        .fill(Color.red)
                        .frame(width: 75, height: 75)
                }
            }
            .padding(.top, 50)
        }
        .navigationTitle(Text("AudioEngine"))
    }
    .onAppear {
        
    }
    }
}

#Preview {
    AudioEngineView()
}
