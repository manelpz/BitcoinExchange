//
//  ViewController.swift
//  BitcoinExchange
//
//  Created by Emmanuel Lopez Guerrero on 25/12/25.
//

import Alamofire
import SwiftyJSON
import UIKit

class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return currencyArray.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return currencyArray[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        print("valor url: " )
        finalURL = baseURL + currencyArray[row]
        getBitcoinData(url: finalURL, currency: currencyArray[row], symbol: currencySymbolArray[row])
    }
    
    func getBitcoinData(url: String, currency: String, symbol: String){
            
            AF.request(url).responseDecodable(of: BitcoinResponse.self){
                response in
                
                switch response.result {

                    case .success(let value):
                        
                        if let price = value.bitcoin[currency] {
                            
                            print(price)
                            print(currency)
                                                    
                            self.bitcoinLabel.text = "\(symbol )\(price)"
                        }

                    case .failure(let error):
                        print(error.localizedDescription)
                    }
            }
        }

    let baseURL = "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies="
    let currencyArray = ["aud", "brl", "cad", "cny", "eur", "gbp", "hkd", "idr", "ils", "inr", "jpy", "mxn", "nok", "nzd", "pln", "ron", "rub", "sek", "sgd", "usd", "zar"]
    let currencySymbolArray = ["$", "R$", "$", "¥", "€", "£", "$", "Rp", "₪", "₹", "¥", "$", "kr", "$", "zł", "lei", "₽", "kr", "$", "$", "R"]
    var finalURL = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let bitcoinYellow = UIColor(
                red: 255/255,
                green: 191/255,
                blue: 64/255,
                alpha: 1
            )
        
        currencyPicker.setValue(bitcoinYellow, forKey: "textColor")
        currencyPicker.delegate = self
        currencyPicker.dataSource = self
        
    }
    
    @IBOutlet weak var bitcoinLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var currencyPicker: UIPickerView!
    
}

