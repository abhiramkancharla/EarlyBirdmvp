//
//  EBButton.swift
//  DataApp
//
//  Created by Abhiram Kancharla on 12/26/24.
//

import SwiftUI

struct EBButton: View {
    
    let title: String
    let background: Color
    let action: () -> Void
    
    var body: some View {
        
        Button {
            action()
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundColor(background)
                
                Text(title)
                    .foregroundColor(.white)
                    .bold()
            }
        }
    }
}

#Preview {
    EBButton(title: "Value", background: .blue, action: { })
}
