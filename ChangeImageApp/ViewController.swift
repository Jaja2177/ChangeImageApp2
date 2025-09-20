//
//  ViewController.swift
//  ChangeImageApp
//
//  Created by Jaja Chung on 2025/9/8.
//

import UIKit

class ViewController: UIViewController {

    let HomePageImageNames: [String] = [
        "HomePageImage1", "HomePageImage2", "HomePageImage3",
    ]
    let HomePageLabelTexts: [String] = [
        "名廚獲得榮譽獎章", "餐廳為著名機構舉辦宴會", "第十家分店於年底開幕",
    ]

    
    var menus: [[MenuItem]] = [
        [ // segment 0
            MenuItem(name: "Ramen Bianca di Neve", imageName: "Main1", price: 1250),
            MenuItem(name: "Duo Latte & Patatine", imageName: "Combo1",price: 950),
            MenuItem(name: "Rotolo alla Frutta & Budino Caramello",imageName: "Dessert1", price: 850),
        ],
        [ // segment 1
            MenuItem(name: "Panino di Carne Ricca", imageName: "Main2",price: 1200),
            MenuItem(name: "Torta al Formaggio & Duo Drink", imageName: "Combo2", price: 1000),
            MenuItem(name: "Torta al Cioccolato Fondente", imageName: "Dessert2", price: 650),
        ],
        [ // segment 2
            MenuItem(name: "Udon Dorato", imageName: "Main3", price: 1100),
            MenuItem(name: "Basco Dolce e Cappuccino", imageName: "Combo3", price: 850),
            MenuItem(name: "Toast al Miele e Burro", imageName: "Dessert3", price: 700),
        ],
        [ // segment 3
            MenuItem(name: "Spaghetti alla Mentaiko", imageName: "Main4", price: 1300),
            MenuItem(name: "Set Dolce Starbucks", imageName: "Combo4", price: 1200),
            MenuItem(name: "Pain Perdu Classico", imageName: "Dessert4", price: 650),
        ],
    ]
    
    //食物圖片
    let FoodImages1: [String] = [
        "Main1", "Combo1", "Dessert1"
    ]
    let FoodImages2: [String] = [
        "Main2", "Combo2", "Dessert2"
    ]
    let FoodImages3: [String] = [
        "Main3", "Combo3", "Dessert3"
    ]
    let FoodImages4: [String] = [
        "Main4", "Combo4", "Dessert4"
    ]
    
    //食物名字
    let FoodNames1: [String] = [
        "Ramen Bianca di Neve ",
        "Duo Latte & Patatine ",
        "Rotolo alla Frutta & Budino Caramello "
    ]

    let FoodNames2: [String] = [
        "Panino di Carne Ricca",
        "Torta al Formaggio & Duo Drink ",
        "Torta al Cioccolato Fondente "
    ]

    let FoodNames3: [String] = [
        "Udon Dorato ",
        "Basco Dolce e Cappuccino ",
        "Toast al Miele e Burro "
    ]

    let FoodNames4: [String] = [
        "Spaghetti alla Mentaiko ",
        "Set Dolce Starbucks ",
        "Pain Perdu Classico "
    ]
    
    let PriceLabels1: [String] = [
        "500", "700", "250"
    ]
    let PriceLabels2: [String] = [
        "450", "560", "280"
    ]
    let PriceLabels3: [String] = [
        "480", "660", "230"
    ]
    let PriceLabels4: [String] = [
        "550", "720", "200"
    ]
    
    
    @IBOutlet weak var HomePageImage: UIImageView!
    @IBOutlet weak var HomePageLabel: UILabel!
    @IBOutlet weak var HomePageImageControl: UIPageControl!

    @IBOutlet weak var LeftArrowButton: UIButton!
    @IBOutlet weak var RightArrowButton: UIButton!

    @IBOutlet weak var MenuSegmentedControl: UISegmentedControl!

    @IBOutlet weak var MenuImage1: UIImageView!
    @IBOutlet weak var MenuImage2: UIImageView!
    @IBOutlet weak var MenuImage3: UIImageView!
    @IBOutlet weak var MenuImage4: UIImageView!

    @IBOutlet weak var MenuLabel1: UITextView!
    @IBOutlet weak var MenuLabel2: UITextView!
    @IBOutlet weak var MenuLabel3: UITextView!
    @IBOutlet weak var MenuLabel4: UITextView!

    //價格label
    @IBOutlet weak var MainPriceLabel1: UILabel!
    @IBOutlet weak var MainPriceLabel2: UILabel!
    @IBOutlet weak var MainPriceLabel3: UILabel!
    @IBOutlet weak var MainPriceLabel4: UILabel!
    
    //UIStepper
    @IBOutlet weak var MainStepper1: UIStepper!
    @IBOutlet weak var MainStepper2: UIStepper!
    @IBOutlet weak var MainStepper3: UIStepper!
    @IBOutlet weak var MainStepper4: UIStepper!
    
    //數量label
    @IBOutlet weak var CountLabel1: UILabel!
    @IBOutlet weak var CountLabel2: UILabel!
    @IBOutlet weak var CountLabel3: UILabel!
    @IBOutlet weak var CountLabel4: UILabel!
    
    @IBOutlet weak var MainQtyLabel1: UILabel!
    @IBOutlet weak var MainQtyLabel2: UILabel!
    @IBOutlet weak var MainQtyLabel3: UILabel!
    @IBOutlet weak var MainQtyLabel4: UILabel!
    
    struct MenuItem {
        let name: String
        let imageName: String
        let price: Int
        var count: Int = 0
    }
    
    var itemCounts: [[Int]] = [
        
    ]
    
    
    
    //計算區
    @IBOutlet weak var TotalCountLabel: UILabel!
    @IBOutlet weak var TotalPriceLabel: UILabel!
    
    var currentIndex: Int = 0
    var MenuIndex: Int = 0
    
    

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        //讓SegmentedControl在畫面一開始就停留在0
        MenuSegmentedControl.selectedSegmentIndex = 0
        
        
        let ProgressTime = UIPageControlTimerProgress(preferredDuration: 5)
        HomePageImageControl.progress = ProgressTime
        ProgressTime.resetsToInitialPageAfterEnd = true
        ProgressTime.resumeTimer()
        
    }

    func updateMenuUI(for segment: Int) {
        let items = menus[segment]
        
       
//        MenuImage1.image = UIImage(named: items[0].imageName)
//        MenuLabel1.text = "\(items[0].name)\n\(items[0].price)"
//        
//        MenuImage2.image = UIImage(named: items[1].imageName)
//        MenuLabel2.text = "\(items[1].name)\n\(items[1].price)"
//        
//        MenuImage3.image = UIImage(named: items[2].imageName)
//        MenuLabel3.text = "\(items[2].name)\n\(items[2].price)"
//        
//        MenuImage4.image = UIImage(named: items[3].imageName)
//        MenuLabel4.text = "\(items[3].name)\n\(items[3].price)"
        
        let steppers = [MainStepper1, MainStepper2, MainStepper3, MainStepper4]
        let countLabels = [CountLabel1, CountLabel2, CountLabel3, CountLabel4]
        for i in 0..<3 {
            steppers[i]?.minimumValue = 0
            steppers[i]?.maximumValue = 99
            steppers[i]?.value = Double(items[i].count)
            countLabels[i]?.text = String("數量：\(items[i].count)")
        }
        
    }
    

    @IBAction func stepperChanged(_ sender: UIStepper) {
        //把觸發這個事件的Stepper, 在Storyboard上設定好的tag值取出來，存到index變數中，可用index來對應陣列的第幾個品項
//        let index = sender.tag-1
//        let newCount = Int(sender.value)
        //menus[]
        
    }
    

    func UpdateHomePageImage() {
        HomePageImage.image = UIImage(named: HomePageImageNames[currentIndex])
        HomePageLabel.text = HomePageLabelTexts[currentIndex]
        HomePageImageControl.currentPage = currentIndex

    }

    @IBAction func HomePageImageChange(_ sender: Any) {
        currentIndex = HomePageImageControl.currentPage
        UpdateHomePageImage()
    }

    @IBAction func NextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func PreImageChang(_ sender: Any) {
        currentIndex =
            (currentIndex - 1 + HomePageImageNames.count)
            % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func RightSwipePreImageChang(_ sender: Any) {
        currentIndex =
            (currentIndex - 1 + HomePageImageNames.count)
            % HomePageImageNames.count
        UpdateHomePageImage()
    }

    @IBAction func LeftSwipeNextImageChang(_ sender: Any) {
        currentIndex = (currentIndex + 1) % HomePageImageNames.count
        UpdateHomePageImage()
    }

    func ChangeMenu() {
        MenuImage1.image = UIImage(named: FoodImages1[MenuIndex])
        MenuLabel1.text = FoodNames1[MenuIndex]
        MainPriceLabel1.text = "NTD.\(PriceLabels1[MenuIndex])"

        MenuImage2.image = UIImage(named: FoodImages2[MenuIndex])
        MenuLabel2.text = FoodNames2[MenuIndex]
        MainPriceLabel2.text = "NTD.\(PriceLabels2[MenuIndex])"

        MenuImage3.image = UIImage(named: FoodImages3[MenuIndex])
        MenuLabel3.text = FoodNames3[MenuIndex]
        MainPriceLabel3.text = "NTD.\(PriceLabels3[MenuIndex])"
        
        MenuImage4.image = UIImage(named: FoodImages4[MenuIndex])
        MenuLabel4.text = FoodNames4[MenuIndex]
        MainPriceLabel4.text = "NTD.\(PriceLabels4[MenuIndex])"
    }

    @IBAction func ChangeMenuSegmented(_ sender: Any) {
        //把分段控制器（UISegmentedControl）目前被選中的 segment 的索引值，存到 MenuIndex 這個變數裡。
        MenuIndex = MenuSegmentedControl.selectedSegmentIndex
        ChangeMenu()
    }
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!

}
