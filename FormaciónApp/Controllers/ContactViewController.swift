//
//  ContactViewController.swift
//  FormaciónApp
//
//  Created by Eduard Giménez on 20/12/2026.
//

import UIKit

class ContactViewController: UIViewController {

    private let contact = Data.getContact()
    
    @IBOutlet weak var emailButton: UIButton!
    @IBOutlet weak var phoneButton: UIButton!
    @IBOutlet weak var webButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        emailButton.setTitle(contact.email, for: .normal)
        webButton.setTitle(contact.url.absoluteString, for: .normal)
        phoneButton.setTitle(contact.phone, for: .normal)
    }

    
    @IBAction func openEmail(_ sender: Any) {
        if let url = URL(string: "mailto:\(contact.email)") {
            UIApplication.shared.open(url)
        }
    }
    
    @IBAction func openPhone(_ sender: Any) {
        if let url = URL(string: "mailto:\(contact.phone)") {
            UIApplication.shared.open(url)
        }
    }
    
    @IBAction func openWeb(_ sender: Any) {
        UIApplication.shared.open(contact.url)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
