//
//  ViewController.swift
//  Pasta Timer
//
//  Created by Selin Su Özdemir on 20.07.2025.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    var cookingTimes = ["Cook Fusilli": 7 , "Cook Penne": 6 , "Cook Farfelle": 6, "Cook Spagetti": 4]
    var timer: Timer?
    var totalTime: Float = 0
    var secondsPassed: Float = 0
    var player: AVAudioPlayer?
    
    
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var bigTitle: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func pastaSelected(_ sender: UIButton) {
        // Timer'ı sıfırla
        timer?.invalidate()
        secondsPassed = 0
        progressBar.progress = 0.0

        // title'ı configuration'dan al
        guard let title = sender.configuration?.title,
              let selectedTime = cookingTimes[title] else {
            print("Buton title eşleşmedi.")
            return
        }

        print("Başlayan: \(title) — Süre: \(selectedTime) saniye")
        totalTime = Float(selectedTime)

        // Timer başlat
        timer = Timer.scheduledTimer(timeInterval: 1.0,
                                     target: self,
                                     selector: #selector(updateTimer),
                                     userInfo: nil,
                                     repeats: true)
    }

    @objc func updateTimer() {
        if secondsPassed < totalTime {
            secondsPassed += 1
            progressBar.progress = secondsPassed / totalTime
        } else {
            timer?.invalidate()
            playSound()
            // Buraya istersen ses çalma fonksiyonu ekleyebilirsin
        }
    }
    func playSound() {
        guard let url = Bundle.main.url(forResource: "mammamia", withExtension: "mp3") else {
            print("Ses dosyası bulunamadı.")
            return
        }

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
            print("Ses çalıyor: mammamia 🎵")
        } catch {
            print("Ses çalma hatası: \(error.localizedDescription)")
        }
    }
}
