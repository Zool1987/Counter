//
//  ViewController.swift
//  Counter
//
//  Created by Юрий Сальников on 23.10.2025.
//

import UIKit

class ViewController: UIViewController {

    // аутлеты для кнопки, счётчика, истории изменений
    @IBOutlet weak var buttonCounter: UIButton!
    @IBOutlet weak var labelCounter: UILabel!
    @IBOutlet weak var historyLabel: UILabel!
    
    // устанавливаем начальное значение для счётчика в 0
    private var counter: Int = 0
    
    // ленивая переменная для даты
    private lazy var currentDateTime: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return df
    }()
    
    // функция обработки даты и приведения ее в строчный вариант dd.MM.yyyy HH:mm:ss
    private func timestamp() -> String{
        currentDateTime.string(from: Date())
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        labelCounter.text = "Значение счётчика: \(counter)" // задали начальное значение при старте приложения
        
    }
    
    // функция обработки события при нажатии на кнопку + , добавляем +1 к текущему значению и обновляем историю
    @IBAction func changeLabelPlus(_ sender: UIButton) {
        counter += 1
        labelCounter.text = "Значение счётчика: \(counter)"
        historyLabel.text = "\(timestamp()) значение изменено на +1"
    }
    
    // функция обработки события при нажатии на кнопку - , добавляем -1 к текущему значению и обновляем историю. Если текущее значение 0, тогда не обновляем счётчик и пишем в историю "попытка уменьшить значение счётчика ниже 0"
    @IBAction func changeLabelMinus(_ sender: UIButton) {
        if counter == 0 {
            historyLabel.text = "\(timestamp()) попытка уменьшить значение счётчика ниже 0"
            return
        }
        counter -= 1
        labelCounter.text = "Значение счётчика: \(counter)"
        historyLabel.text = "\(timestamp()) значение изменено на -1"
    }
//    функция обработки события при нажатии на кнопку reeset. Значение счётчика приравниваем нулю и в историю пишем "значение сброшено"
    @IBAction func changeLabelReset(_ sender: UIButton) {
        counter = 0
        labelCounter.text = "Значение счётчика: \(counter)"
        historyLabel.text = "\(timestamp()) значение сброшено"
    }

}

