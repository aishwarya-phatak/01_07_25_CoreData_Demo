//
//  ViewController.swift
//  01_07_25_CoreData_Demo
//
//  Created by Vishal Jagtap on 26/09/25.
//

import UIKit
import CoreData

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        insertUserRecords()
        retriveUserRecords()
        
    }
    
    
    func insertUserRecords(){
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let managedContext = appDelegate.persistentContainer.viewContext
        
        let userEntity = NSEntityDescription.entity(forEntityName: "User",
                                                    in: managedContext)
        
        let managedObject = NSManagedObject(entity: userEntity!, insertInto: managedContext)
        
        managedObject.setValue("Het", forKey: "username")
        managedObject.setValue("Het@gmail.com", forKey: "email")
        
        let managedObject1 = NSManagedObject(entity: userEntity!, insertInto: managedContext)
        
        managedObject1.setValue("Shrikrishna", forKey: "username")
        managedObject1.setValue("Shrikrishna@gmail.com", forKey: "email")
        
        let managedObject2 = NSManagedObject(entity: userEntity!, insertInto: managedContext)
        
        managedObject2.setValue("Akshay", forKey: "username")
        managedObject2.setValue("Akshay@gmail.com", forKey: "email")
        
        do{
            try managedContext.save()
        }catch{
            print("error")
        }
    }
    
    func retriveUserRecords(){
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let managedContext = appDelegate.persistentContainer.viewContext
        
        let userFetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User")
        
        do{
            let fetchRequestResults = try managedContext.fetch(userFetchRequest) as! [NSManagedObject]
            
            for eachUser in fetchRequestResults{
                let extractedUsername = eachUser.value(forKey: "username")
                let extractedEmail = eachUser.value(forKey: "email")
                print("\(extractedUsername!) -- \(extractedEmail!)")
            }
        }catch{
            print(error)
        }
        
        do{
            try managedContext.save()
        }catch{
            print(error)
        }
    }
}
