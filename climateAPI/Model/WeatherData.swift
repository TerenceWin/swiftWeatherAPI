//
//  WeatherData.swift
//  climateAPI
//
//  Created by Terence Win on 2025/11/20.
//

struct WeatherData: Codable{
    let current_weather: CurrentWeather
    
    func getWeatherName(_ weatherCode: Int) -> String{
        switch weatherCode{
        case 0...1:
            return "sun.max"
        case 2...3:
            return "cloud"
        case 45...48:
            return "cloud.fog"
        case 51...57:
            return "cloud.drizzle"
        case 61...67:
            return "cloud.rain"
        case 71...77:
            return "snow"
        case 80...82:
            return "cloud.rain"
        case 85...86:
            return "snow"
        case 95...99:
            return "cloud.bolt.rain"
        default:
                return "cloud"
        }
    }
}

struct CurrentWeather: Codable{
    let temperature: Double?
    let weathercode: Int?
}
