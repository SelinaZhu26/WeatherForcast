

//
//  ContentView.swift
//  WeatherForcast
//
//  Created by BMCC Lab Guest on 3/10/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack{
            
            DayForecast(day: "Mon", high: 70, low: 50, isRainy: false)
            DayForecast(day: "Tue", high: 50, low: 40, isRainy: true)
        }
    }
    
}

struct DayForecast: View {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
    let colors: [Color] = [.red, .green, .blue, .orange]
    
    var iconName: String{
        if(isRainy == true){
            return "cloud.rain.fill"
        }else{
            return "sun.max.fill"
        }
    }
    var iconColor: Color{
        if isRainy{
            return Color.blue
        }else{
            return Color.yellow
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
            Image(systemName: iconName)
                    .foregroundStyle(iconColor)
            Text("High: \(high)")
            Text("Low: \(low)")
        }
        .padding()
    }

}

#Preview {
    ContentView()
}
