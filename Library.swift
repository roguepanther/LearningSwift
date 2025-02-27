import UIKit

class LibraryItem {

    var title: String
    var itemID: String
    var isCheckedOut: Bool = false
    var checkedOutDate: Date?
    
    init(title: String, itemID:String, isCheckedOut: Bool) {
        self.title = title
        self.itemID = itemID
        self.isCheckedOut = isCheckedOut
        self.checkedOutDate = nil
        // by default, the date of checking out needs to be set at checkOutItem
    }
    
    // method to check out an item
    func checkOutItem() -> Bool {
        // check if item is already checked out
        if(isCheckedOut) {
            print("Error. Item already checked out")
        } else {
            isCheckedOut = true
            checkedOutDate = Date()
            print("Item has been successfully checked out")
            print("Date Checked Out: \(checkedOutDate)")
        }
        return !isCheckedOut
    }
    
    // method to return an item
    func returnItem() {
        // check if checked out. if so, change the ischeckedout to true and confirm return
        if(isCheckedOut) {
            isCheckedOut = false
            print("Item has been returned successfully")
        } else {
            print("Error. Item is not checked out and cannot be returned")
        }
    }
    
    func printDetails() {
        print("Title: \(title),  Item ID: \(itemID), Available: \(isCheckedOut ? "No" : "Yes")")
    }
}

class Book: LibraryItem {
    var author: String
    var pageCount: Int
    
    init(title: String, itemID: String, author: String, pageCount: Int){
        // First initialize the book's own properties
        self.author = author
        self.pageCount = pageCount
        
        super.init(title: title, itemID: itemID, isCheckedOut: false)
    }
    
    override func printDetails() {
        super.printDetails()
        print("Author: \(author)")
        print("Pages: \(pageCount)")
    }
    
    
}

// Create a DVD subclass
class DVD: LibraryItem {
    // add new properties for this class
    var director: String
    var runtime: Int
    
    init(title: String, itemID: String, directedBy director: String, runnningTime runtime: Int) {
        self.director = director
        self.runtime = runtime
        
        super.init(title: title, itemID: itemID, isCheckedOut: false)
    }
    
    override func printDetails() {
        super.printDetails()
        print("Director: \(director)")
        print("Runtime: \(runtime) minutes.")
    }
}

class Magazine: LibraryItem {
    var issueNumber: Int
    var publisher: String
    
    init(title: String, itemID: String, issueNumber: Int, publisher: String) {
        self.issueNumber = issueNumber
        self.publisher = publisher
        
        super.init(title: title, itemID: itemID, isCheckedOut: false)
    }
    
    override func printDetails() {
        super.printDetails()
        print("Issue Number: \(issueNumber)")
        print("Publisher: \(publisher)")
    }
}

let testLibraryItem = LibraryItem(title: "test item", itemID: "Item123", isCheckedOut: false)
testLibraryItem.checkOutItem()
