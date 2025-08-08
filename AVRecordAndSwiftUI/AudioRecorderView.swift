//
//  AudioRecorderView.swift
//  AVRecordAndSwiftUI
//
//  Created by kokome maxkit on 2025/8/8.
//

import SwiftUI
import AVKit

struct AudioRecorderView: View {
    
    @State private var recording: Bool = false
    @State private var audios: [URL] = []
    
    @State var session: AVAudioSession!
    @State var recorder: AVAudioRecorder!
    @State var player: AVAudioPlayer!
    
    var body: some View {
        NavigationStack {
            VStack {
                List(audios, id: \.self) { audio in
                    Button {
                        playAudio(audio: audio)
                    } label: {
                        Text(audio.relativeString)
                    }
                }
                .listStyle(.plain)
                
                Button {
                    recordAudio()
                } label: {
                    ZStack {
                        if recording {
                            Circle()
                                .stroke(Color.white, lineWidth: 5)
                                .frame(width: 85, height: 85)
                        }
                        
                        Circle()
                            .fill(Color.red)
                            .frame(width: 75, height: 75)
                    }
                }
                .padding(.top, 50)
            }
            .navigationTitle(Text("Record Audio"))
        }
        .onAppear {
            setAudioSession()
        }
    }
    
    func setAudioSession() {
        do {
            session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord)
            
            AVAudioApplication.requestRecordPermission { status in
                if status {
                    getAudios()
                    
                    print("Permission Granted")
                } else {
                    print("No Permission")
                }
            }
        } catch {
            print("error:\(error.localizedDescription)")
        }
    }
    
    func getAudios() {
        do {
            let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let result = try FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: nil, options: .producesRelativePathURLs)
            
            audios.removeAll()
            
            for resource in result {
                audios.append(resource)
            }
        } catch {
            print("error:\(error.localizedDescription)")
        }
    }
    
    func recordAudio() {
        if recording {
            recorder.stop()
            recording.toggle()
            
            getAudios()
            
            return
        } else {
            do {
                let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                let fileName = url.appendingPathComponent("myRecord\(audios.count + 1).m4a")
                let settings = [
                    AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                    AVSampleRateKey: 12000,
                    AVNumberOfChannelsKey: 1,
                    AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
                ]
                
                recorder = try AVAudioRecorder(url: fileName, settings: settings)
                recorder.record()
                recording.toggle()
            } catch {
                print("error:\(error.localizedDescription)")
            }
        }
    }
    
    func playAudio(audio: URL) {
        do {
            player = try AVAudioPlayer(contentsOf: audio)
            player.play()
        } catch {
            print("error:\(error.localizedDescription)")
        }
    }
}

#Preview {
    AudioRecorderView()
}
