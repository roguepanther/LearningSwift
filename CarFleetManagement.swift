import UIKit

class Vehicle {
    
    // declare variables
    var make: String
    var model: String
    var year: Int
    var VIN: String
    
    // initialize the variables
    init(make: String, model: String, year: Int, VIN: String) {
        self.make = make
        self.model = model
        self.year = year
        self.VIN = VIN
    }
    
    func getVehicleDetails() -> String{
        return "Make: \(make), Model: \(model), Year: \(year), VIN Number: \(VIN)"
    }
    
    func calculateAge() -> Int {
        let currentYear = Calendar.current.component(.year, from: Date())
        return currentYear - year
    }
    
}

class Car: Vehicle {
    var bodyType: String
    var fuelType: String
    var mileage: Int
    
    init(make: String, model: String, year: Int, VIN: String, bodyType: String, fuelType: String, mileage: Int) {
        self.bodyType = bodyType
        self.fuelType = fuelType
        self.mileage = mileage
        
        super.init(make: make, model: model, year: year, VIN: VIN)
    }
    
    override func getVehicleDetails() -> String {
        return "Make: \(make), Model: \(model), Year: \(year), VIN Number: \(VIN), Body Type: \(bodyType), Fuel Type: \(fuelType), Mileage: \(mileage)"
    }
    
    func serviceNeeded() -> Bool {
        return mileage > 10000
    }
}

class ElectricCar: Car {
    var batteryCapacity: Int
    var range: Int
    
    init(make: String, model: String, year: Int, VIN: String, bodyType: String, mileage: Int, batteryCapacity: Int, range: Int) {
        self.batteryCapacity = batteryCapacity
        self.range = range
        
        super.init(make: make, model: model, year: year, VIN: VIN, bodyType: bodyType, fuelType: "ELECTRIC", mileage: mileage)
    }
    
    func calculateEfficiency(milesDriven: Double, energyConsumed: Double) -> Double {
        guard energyConsumed > 0  else {
            return 0.0 // Avoid division by zero
        }
        
        return milesDriven / energyConsumed
    }
    
    override func serviceNeeded() -> Bool {
        if mileage > 10000 && batteryCapacity < 100 {
            return true
        } else {
            return false
        }
    }
    
    override func getVehicleDetails() -> String {
        return "Make: \(make), Model: \(model), Year: \(year), VIN Number: \(VIN), Body Type: \(bodyType), Mileage: \(mileage), Battery Capacity: \(batteryCapacity), Range: \(range) miles"
    }
}

class FleetManager {
    // Array to store vehicles of any type (Vehicle, Car, ElectricCar)
    private var fleet: [Vehicle] = []
    
    // Method to add a vehicle to the fleet
    func addVehicle(_ vehicle: Vehicle) {
        fleet.append(vehicle)
    }
    
    // Method to display all vehicles in the fleet
    func displayFleet() {
        if fleet.isEmpty {
            print("Fleet is empty!")
            return
        }
        
        print("Fleet Inventory: ")
        for (index, vehicle) in fleet.enumerated() {
            print("Vehicle #\(index + 1): \(vehicle.getVehicleDetails())")
        }
    }
    
    func fleetSize() -> Int {
        return fleet.count
    }
}

// Create Instances of different vehicle types
let vehicle1 = Vehicle(make: "Toyota", model: "Corolla", year: 2022, VIN: "123456")
let car1 = Car(make: "Honda", model: "Civic", year: 2023, VIN: "121212", bodyType: "Sedan", fuelType: "Diesel", mileage: 120000)
let car2 = Car(make: "Audi", model: "A4", year: 2025, VIN: "009988", bodyType: "Coupe", fuelType: "Diesel", mileage: 22000)
let electricCar1 = ElectricCar(make: "Tesla", model: "X", year: 2024, VIN: "4444", bodyType: "Estate", mileage: 234, batteryCapacity: 100, range: 550)
let electricCar2 = ElectricCar(make: "Rivian", model: "RIT", year: 2022, VIN: "3333", bodyType: "Coupe", mileage: 12, batteryCapacity: 100, range: 600)

// Create a Fleet Manager
let fleetManager = FleetManager()

fleetManager.addVehicle(vehicle1)
fleetManager.addVehicle(car1)
fleetManager.addVehicle(car2)
fleetManager.addVehicle(electricCar1)
fleetManager.addVehicle(electricCar2)

// Display the Fleet Inventory
print("Fleet Size: \(fleetManager.fleetSize())")
fleetManager.displayFleet()
