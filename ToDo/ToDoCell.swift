//
//  ToDoCell.swift
//  ToDo
//
//  Created by Tejasv Singh on 12/5/25.
//
import UIKit
class ToDoCell : UITableViewCell{
    
    @IBOutlet weak var todoCell: UILabel!
    
    @IBOutlet weak var checkmarkImage: UIImageView!
    var isChecked: Bool = false
}
