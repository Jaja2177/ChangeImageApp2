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
        "500", //Main1
        "700", //Combe1
        "250"  //Dessert1
    ]
    let PriceLabels2: [String] = [
        "450", //Main2
        "560", //Combo2
        "280"  //Dessert2
    ]
    let PriceLabels3: [String] = [
        "480", //Main3
        "660", //Combo3
        "230"  //Dessert3
    ]
    let PriceLabels4: [String] = [
        "550", //Main4
        "720", //Combo4
        "200"  //Dessert4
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

    //MainMenu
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
    @IBOutlet weak var MainQtyLabel1: UILabel!
    @IBOutlet weak var MainQtyLabel2: UILabel!
    @IBOutlet weak var MainQtyLabel3: UILabel!
    @IBOutlet weak var MainQtyLabel4: UILabel!
    
    //ComboMenu
    //價格label
    @IBOutlet weak var ComboPriceLabel1: UILabel!
    @IBOutlet weak var ComboPriceLabel2: UILabel!
    @IBOutlet weak var ComboPriceLabel3: UILabel!
    @IBOutlet weak var ComboPriceLabel4: UILabel!
    
    //UIStepper
    @IBOutlet weak var ComboStepper1: UIStepper!
    @IBOutlet weak var ComboStepper2: UIStepper!
    @IBOutlet weak var ComboStepper3: UIStepper!
    @IBOutlet weak var ComboStepper4: UIStepper!
    
    //數量label
    @IBOutlet weak var ComboQtyLabel1: UILabel!
    @IBOutlet weak var ComboQtyLabel2: UILabel!
    @IBOutlet weak var ComboQtyLabel3: UILabel!
    @IBOutlet weak var ComboQtyLabel4: UILabel!
    
    //DessertMenu
    //價格label
    @IBOutlet weak var DessertPriceLabel1: UILabel!
    @IBOutlet weak var DessertPriceLabel2: UILabel!
    @IBOutlet weak var DessertPriceLabel3: UILabel!
    @IBOutlet weak var DessertPriceLabel4: UILabel!
    
    //UIStepper
    @IBOutlet weak var DessertStepper1: UIStepper!
    @IBOutlet weak var DessertStepper2: UIStepper!
    @IBOutlet weak var DessertStepper3: UIStepper!
    @IBOutlet weak var DessertStepper4: UIStepper!
    
    //數量label
    @IBOutlet weak var DessertQtyLabel1: UILabel!
    @IBOutlet weak var DessertQtyLabel2: UILabel!
    @IBOutlet weak var DessertQtyLabel3: UILabel!
    @IBOutlet weak var DessertQtyLabel4: UILabel!
    
    @IBOutlet weak var MainMenuPriceQty: UIView!
    @IBOutlet weak var DessertMenuPriceQty: UIView!
    @IBOutlet weak var ComboMenuPriceQty: UIView!
    
    
    //計算區
    @IBOutlet weak var TotalCountLabel: UILabel!
    @IBOutlet weak var TotalPriceLabel: UILabel!
    
    var currentIndex: Int = 0
    var MenuIndex: Int = 0
    
    //產品數量
    var MainQty1: Int = 0
    var MainQty2: Int = 0
    var MainQty3: Int = 0
    var MainQty4: Int = 0
    var ComboQty1: Int = 0
    var ComboQty2: Int = 0
    var ComboQty3: Int = 0
    var ComboQty4: Int = 0
    var DessertQty1: Int = 0
    var DessertQty2: Int = 0
    var DessertQty3: Int = 0
    var DessertQty4: Int = 0
    

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        //讓SegmentedControl在畫面一開始就停留在0
        MenuSegmentedControl.selectedSegmentIndex = 0
        
        
        let ProgressTime = UIPageControlTimerProgress(preferredDuration: 5)
        HomePageImageControl.progress = ProgressTime
        ProgressTime.resetsToInitialPageAfterEnd = true
        ProgressTime.resumeTimer()
        
        MainMenuPriceQty.isHidden = false
        DessertMenuPriceQty.isHidden = true
        ComboMenuPriceQty.isHidden = true
        
        MainPriceLabel1.text = "500"
        MainPriceLabel2.text = "450"
        MainPriceLabel3.text = "480"
        MainPriceLabel4.text = "550"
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
        MenuImage1.image = UIImage(named: FoodImages1[MenuIndex]) //Main菜單的第一張
        MenuLabel1.text = FoodNames1[MenuIndex]

        MenuImage2.image = UIImage(named: FoodImages2[MenuIndex])
        MenuLabel2.text = FoodNames2[MenuIndex]

        MenuImage3.image = UIImage(named: FoodImages3[MenuIndex])
        MenuLabel3.text = FoodNames3[MenuIndex]
        
        MenuImage4.image = UIImage(named: FoodImages4[MenuIndex])
        MenuLabel4.text = FoodNames4[MenuIndex]
        
        MainPriceLabel1.text = "\(PriceLabels1[MenuIndex])"
        MainPriceLabel2.text = "\(PriceLabels2[MenuIndex])"
        MainPriceLabel3.text = "\(PriceLabels3[MenuIndex])"
        MainPriceLabel4.text = "\(PriceLabels4[MenuIndex])"
        
        ComboPriceLabel1.text = "\(PriceLabels1[MenuIndex])"
        ComboPriceLabel2.text = "\(PriceLabels2[MenuIndex])"
        ComboPriceLabel3.text = "\(PriceLabels3[MenuIndex])"
        ComboPriceLabel4.text = "\(PriceLabels4[MenuIndex])"
        
        DessertPriceLabel1.text = "\(PriceLabels1[MenuIndex])"
        DessertPriceLabel2.text = "\(PriceLabels2[MenuIndex])"
        DessertPriceLabel3.text = "\(PriceLabels3[MenuIndex])"
        DessertPriceLabel4.text = "\(PriceLabels4[MenuIndex])"
        
        if MenuIndex == 0 {
            MainMenuPriceQty.isHidden = false
            DessertMenuPriceQty.isHidden = true
            ComboMenuPriceQty.isHidden = true
        } else if MenuIndex == 1 {
            MainMenuPriceQty.isHidden = true
            DessertMenuPriceQty.isHidden = true
            ComboMenuPriceQty.isHidden = false
        } else {
            MainMenuPriceQty.isHidden = true
            DessertMenuPriceQty.isHidden = false
            ComboMenuPriceQty.isHidden = true
        }
    }

    @IBAction func ChangeMenuSegmented(_ sender: Any) {
        //把分段控制器（UISegmentedControl）目前被選中的 segment 的索引值，存到 MenuIndex 這個變數裡。
        MenuIndex = MenuSegmentedControl.selectedSegmentIndex
        ChangeMenu()
    }
    
    @IBAction func StepperValueChanged(_ sender: Any) {
        //數量的值＝Stepper的value
        MainQty1 = Int(MainStepper1.value)
        MainQty2 = Int(MainStepper2.value)
        MainQty3 = Int(MainStepper3.value)
        MainQty4 = Int(MainStepper4.value)
        ComboQty1 = Int(ComboStepper1.value)
        ComboQty2 = Int(ComboStepper2.value)
        ComboQty3 = Int(ComboStepper3.value)
        ComboQty4 = Int(ComboStepper4.value)
        DessertQty1 = Int(DessertStepper1.value)
        DessertQty2 = Int(DessertStepper2.value)
        DessertQty3 = Int(DessertStepper3.value)
        DessertQty4 = Int(DessertStepper4.value)
        
        //數量的label=數量的值
        MainQtyLabel1.text = String(MainQty1)
        MainQtyLabel2.text = String(MainQty2)
        MainQtyLabel3.text = String(MainQty3)
        MainQtyLabel4.text = String(MainQty4)
        ComboQtyLabel1.text = String(ComboQty1)
        ComboQtyLabel2.text = String(ComboQty2)
        ComboQtyLabel3.text = String(ComboQty3)
        ComboQtyLabel4.text = String(ComboQty4)
        DessertQtyLabel1.text = String(DessertQty1)
        DessertQtyLabel2.text = String(DessertQty2)
        DessertQtyLabel3.text = String(DessertQty3)
        DessertQtyLabel4.text = String(DessertQty4)
        
        //計算商品數量、總金額
        CalculateTotalPrice()
    }
    
    func CalculateTotalPrice() {
        //MainPriceLabel.text是Optional (UILabel.text的型別是String?)
        //用！強制解包，把String?變成String
        //Int("字串")會回傳Int?，所以再加一個！把Int?轉成Int
        let MainPrice1 = Int(MainPriceLabel1.text!)!
        let MainPrice2 = Int(MainPriceLabel2.text!)!
        let MainPrice3 = Int(MainPriceLabel3.text!)!
        let MainPrice4 = Int(MainPriceLabel4.text!)!
        let ComboPrice1 = Int(ComboPriceLabel1.text!)!
        let ComboPrice2 = Int(ComboPriceLabel2.text!)!
        let ComboPrice3 = Int(ComboPriceLabel3.text!)!
        let ComboPrice4 = Int(ComboPriceLabel4.text!)!
        let DessertPrice1 = Int(DessertPriceLabel1.text!)!
        let DessertPrice2 = Int(DessertPriceLabel2.text!)!
        let DessertPrice3 = Int(DessertPriceLabel3.text!)!
        let DessertPrice4 = Int(DessertPriceLabel4.text!)!
        
        let totalQty = MainQty1 + MainQty2 + MainQty3 + MainQty4 + ComboQty1 + ComboQty2 + ComboQty3 + ComboQty4 + DessertQty1 + DessertQty2 + DessertQty3 + DessertQty4
        
        let totalPrice = MainPrice1 * MainQty1 + MainPrice2 * MainQty2 + MainPrice3 * MainQty3 + MainPrice4 * MainQty4 + ComboPrice1 * ComboQty1 + ComboPrice2 * ComboQty2 + ComboPrice3 * ComboQty3 + ComboPrice4 * ComboQty4 + DessertPrice1 * DessertQty1 + DessertPrice2 * DessertQty2 + DessertPrice3 * DessertQty3 + DessertPrice4 * DessertQty4
        
        //總價顯示金錢格式
        let priceformatter = NumberFormatter()
        priceformatter.numberStyle = .currency
        priceformatter.maximumFractionDigits = 0
        let PriceString = priceformatter.string(from: NSNumber(value: totalPrice))!
        
        //項目數量、總價字串
        TotalCountLabel.text = String(totalQty)
        TotalPriceLabel.text = String(PriceString)
        
    }
    
    @IBAction func ClearButton(_ sender: Any) {
        MainStepper1.value = 0
        MainStepper2.value = 0
        MainStepper3.value = 0
        MainStepper4.value = 0
        ComboStepper1.value = 0
        ComboStepper2.value = 0
        ComboStepper3.value = 0
        ComboStepper4.value = 0
        DessertStepper1.value = 0
        DessertStepper2.value = 0
        DessertStepper3.value = 0
        DessertStepper4.value = 0
        
        MainQtyLabel1.text = "0"
        MainQtyLabel2.text = "0"
        MainQtyLabel3.text = "0"
        MainQtyLabel4.text = "0"
        ComboQtyLabel1.text = "0"
        ComboQtyLabel2.text = "0"
        ComboQtyLabel3.text = "0"
        ComboQtyLabel4.text = "0"
        DessertQtyLabel1.text = "0"
        DessertQtyLabel2.text = "0"
        DessertQtyLabel3.text = "0"
        DessertQtyLabel4.text = "0"
        
        TotalPriceLabel.text = "0"
        TotalCountLabel.text = "0"
    }
    
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!

}
