//
//  ViewController.swift
//  ToDo
//
//  Created by Tejasv Singh on 12/5/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    var todos: [String] = ["Get Gorceries","Pick up Grandma", "Go to Gym"]
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        todos.count
    }
    
    @IBOutlet weak var todoTableView: UITableView!
    @IBAction func addToDo(_ sender: Any) {
        let todoAlert = UIAlertController(title:"Add Todo", message:"Add a new todo", preferredStyle: .alert)
        todoAlert.addTextField()
        let addTodoAction = UIAlertAction(title:"Add", style: .default){(action) in
            let newTodo = todoAlert.textFields![0]
            self.todos.append(newTodo.text!)
            self.todoTableView.reloadData()
        }
        let cancelAction = UIAlertAction(title:"Cancel", style: .default)
        todoAlert.addAction(addTodoAction)
        todoAlert.addAction(cancelAction)
        present(todoAlert, animated: true)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ToDoCell", for: indexPath) as! ToDoCell
        cell.todoCell.text = todos[indexPath.row]
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int{
        1
    }
    override func viewDidLoad() {
        super.viewDidLoad()
       
        // Do any additional setup after loading the view.
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        let cell = tableView.cellForRow(at: indexPath) as! ToDoCell
        if cell.isChecked == false{
            cell.checkmarkImage.image = UIImage(named: "checkmarkImage.png")
            cell.isChecked = true
        }
        else{
            cell.checkmarkImage.image = nil
            cell.isChecked = false
        }
    }
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath){
        if editingStyle == .delete{
            todos.remove(at: indexPath.row)
            todoTableView.reloadData()
        }
    }

}

