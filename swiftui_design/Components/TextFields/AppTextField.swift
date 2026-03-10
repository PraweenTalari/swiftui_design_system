//
//  AppTextField.swift
//  swiftui_design
//
//  Created by Praveen Talari on 10/03/26.
//

import Foundation
import SwiftUI
public struct AppTextField: View {
    @Binding var text: String
    var placeholder: String
    public init(text: Binding<String>, placeholder: String) {
           self._text = text
           self.placeholder = placeholder
       }
    public var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
    }
}


public struct AppTextFieldFloat: View {

    @Binding var text: String
    var placeholder: String
    var showError: Bool

    @FocusState private var isFocused: Bool
    @State private var isFloating = false

    public init(text: Binding<String>, placeholder: String, showError: Bool) {
        self._text = text
        self.placeholder = placeholder
        self.showError = showError
    }

    public var body: some View {

        VStack(alignment: .trailing, spacing: 4) {

            ZStack(alignment: .leading) {

                RoundedRectangle(cornerRadius: 8)
                    .stroke(showError ? Color.red : Color.gray.opacity(0.5), lineWidth: 1)
                    .frame(height: 56)

                TextField("", text: $text)
                    .focused($isFocused)
                    .padding(.horizontal)
                    .frame(height: 56)
                    .onChange(of: text) {
                        updateFloatingState()
                    }
                    .onChange(of: isFocused) {
                        updateFloatingState()
                    }

                Text(placeholder)
                    .foregroundColor(showError ? .red : .gray)
                    .padding(.horizontal, 4)
                    .background(Color.white)
                    .offset(x: 12, y: isFloating ? -28 : 0)
                    .scaleEffect(isFloating ? 0.85 : 1, anchor: .leading)
                    .animation(.easeInOut(duration: 0.2), value: isFloating)
            }

            if showError {
                Text("Field cannot be empty")
                    .font(.caption)
                    .foregroundColor(.red)
                    .padding(.leading, 4)
            }
        }
    }

    private func updateFloatingState() {
        if isFocused || !text.isEmpty {
            isFloating = true
        } else {
            isFloating = false
        }
    }
}


