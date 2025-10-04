//
//  DonaView.swift
//  GraficasWithSwift
//
//  Created by WIN603 on 03/10/25.
//

import SwiftUI
import Charts

struct DonaView: View {
    let valores:[(String, Int, Color)]=[
        ("Hangzhou Kuaizhi Technology", 504135, .blue),
        ("Others", 442495, .purple),
        ("MercadoLibre", 184121, .mint),
        ("TEMU", 80293, .pink),
        ("Netflix", 37002, .yellow)
    ]
    var body: some View {
        VStack {
            HStack {
                Text("Top buyers of your inventory")
                Spacer()
                Image(systemName: "arrow.up.left.and.arrow.down.right")
            }
            Chart(valores, id:\.0){ mes in
                SectorMark(
                    angle: .value("Ganancias", mes.1),
                    innerRadius: .ratio(0.5),
                    angularInset: 1.5
                )
                .foregroundStyle(mes.2)
            }
            .frame(height: 300)
            .aspectRatio(1, contentMode: .fit)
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
        }
        .padding()
       
    }
}

#Preview {
    DonaView()
}
