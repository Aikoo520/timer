//
//  SecondViewController.swift
//  Timer
//
//  Created by Айгерим Акылбекова on 22.02.2026.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var LABEL: UILabel!
    var time = 0
    var timer = Timer()
    var savedTime = 0
    var isTimeRunning = false
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        LABEL.text = timeString(time: time)
        savedTime = time
    }
    @objc func countTime(){
        if time < 0 {
            timer.invalidate()
            return
        }
        LABEL.text = timeString(time: time)
        time -= 1
        isTimeRunning = true
        
    }
    @IBAction func startTimer(_ sender: Any) {
        if isTimeRunning {
            return
        }
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
    }
    @IBAction func zero(_ sender: Any) {
        LABEL.text = timeString(time: time)
        time = 0
    }
    
    @IBAction func stopTimer(_ sender: Any) {
        timer.invalidate()
        isTimeRunning = false
    }
    
    @IBAction func restartTime(_ sender: Any) {
        timer.invalidate()
        isTimeRunning = false
        time = savedTime
        LABEL.text = timeString(time: time)
        
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    func timeString(time: Int) -> String {
           let hour = time / 3600
           let minute = time / 60 % 60
           let second = time % 60

           // return formated string
           return String(format: "%02i:%02i:%02i", hour, minute, second)
       }

}
