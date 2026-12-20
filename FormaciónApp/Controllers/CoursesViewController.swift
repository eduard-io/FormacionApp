//
//  CoursesViewController.swift
//  FormaciónApp
//
//  Created by Eduard Giménez on 20/12/2026.
//

import UIKit

class CoursesViewController: UIViewController {

    private var courses: [CourseModel] = []
    
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        courses = Data.getCourses()
        
        // Set ourselves as UITableViewDataSource provider
        tableView.dataSource = self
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

// Implement the UITableViewProtocol
// See
// - https://developer.apple.com/documentation/uikit/filling-a-table-with-data
// - https://developer.apple.com/documentation/uikit/uitableviewdatasource
extension CoursesViewController: UITableViewDataSource {
    // Provice number of rows and (optionally) sections
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return courses.count;
    }
    
    // Provides the data for each cell
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Ask for a cell of the appropiate type
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "CourseCell",
            for: indexPath
        ) as! CourseCell
        
        // Retrieve course
        let course = courses[indexPath.row]
        
        // Configure the cell content
        cell.nameLabel.text = course.name
        cell.descriptionLabel.text = course.description
        cell.daysLabel.text = "Duración: \(course.duration_days) días"
        
        return cell
    }
}
