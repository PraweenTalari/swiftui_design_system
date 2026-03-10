//
//  DemoView.swift
//  swiftui_design
//
//  Created by Praveen Talari on 10/03/26.
//

import Foundation
import SwiftUI

struct DemoView: View {
    @State private var text: String = ""
    @State private var showError = false
    var body: some View {
        VStack(spacing: 20) {

            Text("UI Components Demo")
                        .font(.title.bold())
            AppTextFieldFloat(text: $text, placeholder: "Enter name", showError: showError)
            Button(action: {
                print("Button tapped with text: \(text)")
                if text.isEmpty {
                                    showError = true
                                } else {
                                    showError = false
                                }
            }) {
                Text("Submit")
                    .frame(maxWidth: .infinity)
                    .padding()
            }

        }
                .padding()
    }
    
}

#Preview {
    DemoView()
}

