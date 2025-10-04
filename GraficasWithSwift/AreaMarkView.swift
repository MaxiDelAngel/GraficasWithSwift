//
//  AreaMarkView.swift
//  GraficasWithSwift
//
//  Created by WIN603 on 03/10/25.
//

import SwiftUI
import Charts
struct AreaMarkView: View {
    let valores:[(String, Double, Color)]=[
        ("01 Sep", 255, .blue),
        ("02 Sep", 51, .blue),
        ("03 Sep", 51.2, .blue),
        ("04 Sep", 103, .blue),
        ("05 Sep", 86, .blue),
        ("06 Sep", 108, .blue),
        ("07 Sep", 75, .blue),
        ("08 Sep", 53, .blue),
        ("09 Sep", 66, .blue),
        ("10 Sep", 54, .blue),
        ("11 Sep", 133, .blue),
        ("12 Sep", 171, .blue),
        ("13 Sep", 171, .blue),
        ("14 Sep", 171, .blue),
        ("15 Sep", 126, .blue),
        ("16 Sep", 122, .blue),
        ("17 Sep", 117, .blue)
    ]
    var body: some View {
        VStack {
            HStack {
                Text("Daily Revenue")
                    .font(.headline)
                Spacer()
                Image(systemName: "chart.line.uptrend.xyaxis")
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal){
                Chart {
                    ForEach(valores, id: \.0) { dia in
                        AreaMark(
                            x: .value("Date", dia.0),
                            y: .value("Price", dia.1)
                        )
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.blue.opacity(0.6), Color.blue.opacity(0.1)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .interpolationMethod(.catmullRom)
                    }
                }.frame(minWidth: 1200, maxHeight:600)
                .chartYAxis {
                    AxisMarks(position: .leading) { value in
                        AxisGridLine()
                        AxisValueLabel {
                            if let price = value.as(Double.self) {
                                Text("$\(Int(price)).00")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
                .chartXAxis {
                    AxisMarks { value in
                        AxisValueLabel {
                            if let label = value.as(String.self) {
                                Text(label)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
    
            
            HStack {
                Circle()
                    .frame(width: 10, height: 10)
                    .foregroundStyle(Color.blue)
                Text("Revenue")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.top, 8)
        }
        .padding()
    }

}

#Preview {
    AreaMarkView()
}
