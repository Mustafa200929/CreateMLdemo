//
//  InsightView.swift
//  Challenge 2
//
//  Created by Mustafa Topiwala on 27/10/25.
//

import SwiftUI

struct InsightView: View {
    @EnvironmentObject var processor: ImageProcessor
    @State private var showHome: Bool = false

    private func imageView(from anyImage: Any?) -> some View {
        Group {
            if let uiImage = anyImage as? UIImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
            } else {
                Image(systemName: "photo")
                    .imageScale(.large)
                    .foregroundStyle(.secondary)
            }
        }
    }
    private func readableLabel(from raw: String) -> String {
        let separators = CharacterSet(charactersIn: "_- ")
        let parts = raw
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
            .components(separatedBy: separators)
            .filter { !$0.isEmpty }
        let title = parts.map { $0.prefix(1).uppercased() + $0.dropFirst() }.joined(separator: " ")
        return title.isEmpty ? raw : title
    }

    var body: some View {
        VStack{
            HStack{
                Button{
                    showHome.toggle()
                }label:{
                    Image(systemName: "house")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .padding(.leading,30)
                        .foregroundStyle(Colours.text)
                    Spacer()
                }
                .buttonStyle(.plain)
                .fullScreenCover(isPresented: $showHome) {
                    ImageView()
                }
            }
            if let topType = processor.currentSession.topType{
                Text("Top model prediction: \(readableLabel(from: topType))")
                    .padding()
                    .foregroundStyle(Colours.text)
                    .background(Colours.celadon)
                    .opacity(0.85)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .multilineTextAlignment(.center)
                    .frame(width: 300)
            } else {
                Text("Something went wrong")
                    .padding()
                    .foregroundStyle(Colours.text)
                    .background(Colours.celadon)
                    .opacity(0.85)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .multilineTextAlignment(.center)
                    .frame(width: 300)
            }
                
                imageView(from: processor.currentSession.topImage)
                    .frame(maxWidth: 400)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding()
                
                
                if let bottomType = processor.currentSession.bottomType{
                    Text("Bottom model prediction: \(readableLabel(from: bottomType))")
                        .padding()
                        .foregroundStyle(Colours.text)
                        .background(Colours.celadon)
                        .opacity(0.85)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .multilineTextAlignment(.center)
                        .frame(width: 300)
                } else {
                    Text("Something went wrong")
                        .padding()
                        .foregroundStyle(Colours.text)
                        .background(Colours.celadon)
                        .opacity(0.85)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .multilineTextAlignment(.center)
                        .frame(width: 300)
                }
                    
                    imageView(from: processor.currentSession.bottomImage)
                        .frame(maxWidth: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding()
                    
                }
        
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Colours.bone)
        
        
    }
}

#Preview {
    InsightView()
        .environmentObject(ImageProcessor())
}
