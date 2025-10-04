//
//  BarView.swift
//  GraficasWithSwift
//
//  Created by WIN603 on 03/10/25.
//

import SwiftUI
import Charts
struct BarView: View {
    let valores:[(String, Int, Color)]=[
        ("Mexico", 213546, .purple.opacity(3)),
        ("Colombia", 70663, .purple.opacity(3)),
        ("Argentina", 70369, .purple.opacity(3)),
        ("Peru", 52825, .purple.opacity(3)),
        ("Chile", 52122, .purple.opacity(3)),
        ("Ecuador", 34649, .purple.opacity(3)),
        ("Bolivia", 32137, .purple.opacity(3)),
        ("Costa Rica", 22998, .purple.opacity(3)),
        ("Guatemala", 18612, .purple.opacity(3)),
        ("Panama", 14899, .purple.opacity(3)),
        
    ]
    var body: some View {
        VStack {
            Chart {
                ForEach(valores, id: \.0) { mes in
                    BarMark(
                        x: .value("Mes", mes.0),
                        y: .value("Ganancias", mes.1)
                    )
                    .foregroundStyle(mes.2)
                }
            }
            .chartXAxis(.hidden)
            .chartYAxis(.hidden)
            .frame(maxWidth: .infinity, maxHeight: 150)
            .padding()
            
            VStack(spacing: 8) {
                ForEach(valores, id: \.0) { valor in
                    HStack {
                        Circle()
                            .frame(width: 10, height: 10)
                            .foregroundStyle(valor.2)
                        Text(valor.0)
                            .font(.body)
                        Spacer()
                        Text("\(valor.1)")
                            .font(.body)
                    }
                }
            }
            .padding(.horizontal)
        }.padding().frame(width: 350, height: 600)
    }
}

#Preview {
    BarView()
}
