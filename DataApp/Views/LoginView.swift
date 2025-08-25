//
//  LoginView.swift
//  DataApp
//
//  Created by Abhiram Kancharla on 12/26/24.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewViewModel()
    
    var body: some View {
        
        NavigationView {
            VStack {
                
                // Header
                HeaderView(title: "Early Bird", subtitle: "Order food faster", angle: 15, background: .indigo)
                
                // Login Form
                Form {
                    
                    if !viewModel.errormessage.isEmpty {
                        Text(viewModel.errormessage)
                            .foregroundColor(.red)
                    }
                    
                    TextField("Email Address", text: $viewModel.email)
                        .autocapitalization(.none)
                    SecureField("Password", text: $viewModel.password)
                        .autocorrectionDisabled()
                    
                    EBButton(title: "Log In", background: .blue) {
                        viewModel.login()
                    }
                    .padding()
                    
                }
                .offset(y: -50)
                
                // Create Account
                
                VStack {
                    Text("New around here?")
                    NavigationLink("Create an account", destination: RegisterView())
                }
                .padding(.bottom, 50)
                
                Spacer()
            }
        }
    }
}

#Preview {
    LoginView()
}
