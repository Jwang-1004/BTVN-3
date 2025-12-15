//
//  CalculatorApp.swift
//  Calculator
//
//  Created by Giang Võ Nguyễn Trường on 15/12/25.
//

import SwiftUI

@main
struct CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            CalculatingView()
        }
    }
}
import SwiftUI

struct CalculatingView: View {
   
    @State private var number1: String = ""
    @State private var number2: String = ""
    @State private var resultMessage: String = ""
    @State private var selectedOp: String = ""
    
    var body: some View {
        VStack(spacing: 25) {
            
           
            Text("Calculator")
                .font(.system(size: 24, weight: .semibold))
                .padding(.top, 30)
            TextField("First Number Plz", text: $number1)
                .padding()
                .keyboardType(.default)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                )
                .padding(.horizontal)
            HStack(spacing: 20) {
                CalculatorButton(icon: "plus", color: .red, op: "+")
                CalculatorButton(icon: "minus", color: .orange, op: "-")
                CalculatorButton(icon: "multiply", color: .purple, op: "*")
                CalculatorButton(icon: "divide", color: .black, op: "/")
            }
            TextField("Second or I kill u", text: $number2)
                .padding()
                .keyboardType(.default)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                )
                .padding(.horizontal)
            
            HStack {
                Text("Result:")
                    .font(.headline)
                Text(resultMessage)
                    .font(.title3.bold())
                Spacer()
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .onTapGesture {
            hideKeyboard()
        }
    }
    
    func CalculatorButton(icon: String, color: Color, op: String) -> some View {
        Button(action: {
            self.selectedOp = op
            calculate(operation: op)
            hideKeyboard()
        }) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .bold))
                .frame(width: 60, height: 60)
                .background(color)
                .foregroundColor(.white)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: selectedOp == op ? 3 : 0)
                )
                .shadow(radius: 3)
        }
    }
    
    func calculate(operation: String) {
        guard let n1 = Double(number1), let n2 = Double(number2) else {
            resultMessage = "Vui lòng nhập số hợp lệ"
            return
        }
        
        var ketQua: Double = 0
        
        switch operation {
        case "+":
            ketQua = n1 + n2
        case "-":
            ketQua = n1 - n2
        case "*":
            ketQua = n1 * n2
        case "/":
            if n2 == 0 {
                resultMessage = "Không thể chia cho 0"
                return
            }
            ketQua = n1 / n2
        default:
            break
        }
        
        if ketQua.truncatingRemainder(dividingBy: 1) == 0 {
            resultMessage = String(format: "%.0f", ketQua)
        } else {
            resultMessage = String(ketQua)
        }
    }
    
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

struct Practice03View_Previews: PreviewProvider {
    static var previews: some View {
        CalculatingView()
    }
}
