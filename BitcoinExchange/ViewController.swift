//
//  ViewController.swift
//  BitcoinExchange
//
//  Created by Emmanuel Lopez Guerrero on 25/12/25.
//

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
    

    let baseURL = "https://apiv2.bitcoinaverage.com/indices/global/ticker/BTC"
    let currencyArray = ["AUD", "BRL","CAD","CNY","EUR","GBP","HKD","IDR","ILS","INR","JPY","MXN","NOK","NZD","PLN","RON","RUB","SEK","SGD","USD","ZAR"]
    var finalURL = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        let bitcoinYellow = UIColor(
                red: 255/255,
                green: 191/255,
                blue: 64/255,
                alpha: 1
            )
        
        currencyPicker.setValue(bitcoinYellow, forKey: "textColor")
        currencyPicker.delegate = self
        

    }

    @IBOutlet weak var priceLabel: UILabel!
    
    @IBOutlet weak var currencyPicker: UIPickerView!
    
}

