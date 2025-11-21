//
//  ViewController.swift
//  climateAPI
//
//  Created by Terence Win on 2025/11/20.
//

import UIKit

class ViewController: UIViewController, WeatherManagerDelegate{
    
    func didUpdateUI(_ weatherManager: WeatherManager, weather: WeatherModel) {
        DispatchQueue.main.sync {
            self.weatherLabel.text = String(weather.weatherName!)
            self.temperatureLabel.text = String(weather.temp!) + "°C"
            self.weatherIMage.image = UIImage(systemName: String(weather.weatherName!))
        }
    }
    
    func didFailWithError(error: any Error) {
        print(error)
    }
    
    
    @IBOutlet weak var weatherLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var weatherIMage: UIImageView!
    @IBOutlet weak var cityTextField: UITextField!
    
    var weatherManager = WeatherManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cityTextField.delegate = self
        weatherManager.delegate = self
    }
}
    
    
//MARK: - UITextFieldDelegate

extension ViewController: UITextFieldDelegate{
    
    @IBAction func searchPressed(_ sender: UIButton){
        cityTextField.endEditing(true)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if(textField.text != ""){
            return true
        }else{
            textField.placeholder = "Type a city name"
            return false
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
        if let city = textField.text{
            weatherManager.fetchWeather(city)
        }
        
        textField.text = ""
        textField.placeholder = "City Name"
    }
}

