//
//  ContentView.swift
//  project
//
//  Created by DPI Student 058 on 7/13/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var audioManager = AudioManager()
    
    var body: some View {
        NavigationView {
            VStack {
                // List of Recordings
                if audioManager.recordings.isEmpty {
                    Spacer()
                    Text("No recordings yet.")
                        .foregroundColor(.gray)
                    Spacer()
                } else {
                    List(audioManager.recordings, id: \.self) { recording in
                        HStack {
                            Image(systemName: "waveform")
                                .foregroundColor(.blue)
                            
                            Text(recording.lastPathComponent)
                                .lineLimit(1)
                            
                            Spacer()
                            
                            Button(action: {
                                if audioManager.isPlaying {
                                    audioManager.stopPlaying()
                                } else {
                                    audioManager.startPlaying(url: recording)
                                }
                            }) {
                                Image(systemName: audioManager.isPlaying ? "stop.fill" : "play.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Voice Memos")
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    // Record Button
                    Button(action: {
                        if audioManager.isRecording {
                            audioManager.stopRecording()
                        } else {
                            if audioManager.isPlaying {
                                audioManager.stopPlaying()
                            }
                            audioManager.startRecording()
                        }
                    }) {
                        HStack {
                            Image(systemName: audioManager.isRecording ? "stop.circle.fill" : "mic.circle.fill")
                                .font(.title)
                                .foregroundColor(audioManager.isRecording ? .red : .red)
                            Text(audioManager.isRecording ? "Stop Recording" : "Start Recording")
                                .foregroundColor(.red)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
