//
//  WeatherManager.swift
//  climateAPI
//
//  Created by Terence Win on 2025/11/20.
//

import Foundation

protocol WeatherManagerDelegate{
    func didUpdateUI(_ weatherManager: WeatherManager, weather: WeatherModel)
    func didFailWithError(error: Error)
}

class WeatherManager{
    let coordinatesAPI = "https://nominatim.openstreetmap.org/search"
    let weatherAPI = "https://api.open-meteo.com/v1/forecast"

    var delegate: WeatherManagerDelegate?
    
    func fetchWeather(_ cityName: String){
        let apiForCity = "\(coordinatesAPI)?q=\(cityName)&format=json"
        getCoordinates(api: apiForCity)
            
    }
    
    func getCoordinates(api stringApi: String){
        if let url = URL(string: stringApi) {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url){ data, response, error in
                if error != nil{
                    self.delegate?.didFailWithError(error: error!)
                }
                
                if let safeData = data{
                    if let coordinates = self.parseJSON_coordinates(coordinatesData: safeData){
                        let lat = String(coordinates.lat!)
                        let lon = String(coordinates.lon!)
                        let apiForWeather = "\(self.weatherAPI)?latitude=\(lat)&longitude=\(lon)&current_weather=true"
                        self.getWeather(api: apiForWeather)
                    }
                }
            }
            task.resume()
        }
    }
    
    func getWeather(api stringApi: String){
        if let url = URL(string: stringApi){
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url){ data, responses, error in
                if error != nil{
                    self.delegate?.didFailWithError(error: error!)
                }
                
                if let safeData = data{
                    if let weather = self.parseJSON_weather(weatherData: safeData){
                        self.delegate?.didUpdateUI(self, weather: weather)
                    }
                }
            }
            task.resume()
        }
    }
    
    func parseJSON_weather( weatherData: Data) -> WeatherModel?{
        let decoder = JSONDecoder()
        do{
            let decodedWeather = try decoder.decode(WeatherData.self, from: weatherData)
            let temperature = Double(decodedWeather.current_weather.temperature!)
            let code = Int(decodedWeather.current_weather.weathercode!)
            let weatherName = decodedWeather.getWeatherName(code)
            
            let returnWeather = WeatherModel(temp: temperature, weatherName: weatherName)
            return returnWeather
        }catch{
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
    
    
    func parseJSON_coordinates( coordinatesData: Data) -> CoordinatesData?{
        let decoder = JSONDecoder()
        do{
            let decodedCoordinates = try decoder.decode([CoordinatesData].self, from: coordinatesData)
            let lat = decodedCoordinates[0].lat
            let lon = decodedCoordinates[0].lon
            let name = decodedCoordinates[0].name
            let displayName = decodedCoordinates[0].display_name
            let returnCoordinates = CoordinatesData(lat: lat, lon: lon, name: name, display_name: displayName)
            return returnCoordinates
        }catch{
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
}
