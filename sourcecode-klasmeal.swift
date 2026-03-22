import SwiftUI

// MARK: - Models
struct FoodItem: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let calories: Int
    var quantity: Int = 0
}

// MARK: - Main Content View
struct ContentView: View {
    @State private var selectedTransaction: String? = nil
    @State private var navigateToMenu = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Spacer(minLength: 40)
                
                // Welcome Header
                ZStack {
                    LinearGradient(gradient: Gradient(colors: [Color.yellow.opacity(0.9), Color.black.opacity(0.1)]), startPoint: .topLeading, endPoint: .bottomTrailing)
                        .frame(height: 250)
                        .cornerRadius(30)
                        .shadow(radius: 8)
                        .padding(.horizontal)
                    
                    VStack(spacing: 10) {
                        Image(systemName: "fork.knife.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 80)
                            .foregroundColor(.black)
                        
                        Text("TIP Canteen")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.black)
                            .shadow(radius: 2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text("Order your meals easily! Reserve or pick up instantly. Enjoy our delicious dishes and snacks without missing your classes!")
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                            .padding(.horizontal)
                    }
                }
                
                HStack(spacing: 20) {
                    // Reservation Panel
                    VStack(spacing: 5) {
                        Image(systemName: "calendar")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 80)
                            .foregroundColor(.black)
                        Text("Reservation")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.black)
                        Text("Reserve now and pick up later")
                            .font(.caption)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, minHeight: 150)
                    .padding()
                    .background(Color.yellow)
                    .cornerRadius(25)
                    .shadow(radius: 5)
                    .onTapGesture {
                        selectedTransaction = "Reservation"
                        navigateToMenu = true
                    }
                    
                    // Actual Order Panel
                    VStack(spacing: 5) {
                        Image(systemName: "cart")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 80)
                            .foregroundColor(.black)
                        Text("Actual Order")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.black)
                        Text("Order instantly and pick up now")
                            .font(.caption)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, minHeight: 150)
                    .padding()
                    .background(Color.yellow)
                    .cornerRadius(25)
                    .shadow(radius: 5)
                    .onTapGesture {
                        selectedTransaction = "Actual Order"
                        navigateToMenu = true
                    }
                }
                .padding(.horizontal)
                
                Text("Make your mealtime faster and easier with TIP Canteen App! Select how you want to receive your meals above.")
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                
                Image(systemName: "sparkles")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
                    .foregroundColor(.yellow.opacity(0.7))
                
                // Navigation Link
                NavigationLink(
                    destination: MenuView(transactionType: selectedTransaction ?? "Actual Order"),
                    isActive: $navigateToMenu,
                    label: { EmptyView() }
                )
            }
            .edgesIgnoringSafeArea(.top)
            .background(Color.black.opacity(0.05).edgesIgnoringSafeArea(.all))
        }
    }
}

// MARK: - Menu View
struct MenuView: View {
    var transactionType: String
    
    @State private var foodItems: [FoodItem] = [
        FoodItem(name: "Adobo", price: 80, calories: 400),
        FoodItem(name: "Sinigang", price: 90, calories: 350),
        FoodItem(name: "Tapsilog", price: 90, calories: 450),
        FoodItem(name: "Tocilog", price: 90, calories: 450),
        FoodItem(name: "Burger", price: 50, calories: 450),
        FoodItem(name: "Pasta", price: 80, calories: 550),
        FoodItem(name: "Coke", price: 25, calories: 150),
        FoodItem(name: "Pepsi", price: 25, calories: 150),
        FoodItem(name: "Royal", price: 25, calories: 140),
        FoodItem(name: "Lucky Day Kopiko", price: 30, calories: 90),
        FoodItem(name: "Sting", price: 26, calories: 120),
        FoodItem(name: "Hopia", price: 10, calories: 200),
        FoodItem(name: "Empanada", price: 25, calories: 250),
        FoodItem(name: "Egg Pie", price: 25, calories: 220)
    ]
    
    @State private var showStudentInfo = false
    
    var totalPrice: Double {
        foodItems.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            Text("\(transactionType) Menu")
                .font(.title)
                .bold()
                .padding(.top)
            
            ScrollView {
                VStack(spacing: 15) {
                    ForEach($foodItems) { $item in
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text(item.name)
                                    .font(.title2)
                                    .bold()
                                Text("Price: ₱\(item.price, specifier: "%.2f")")
                                Text("Calories: \(item.calories)")
                            }
                            Spacer()
                            Stepper("", value: $item.quantity, in: 0...10)
                                .labelsHidden()
                                .frame(width: 120)
                            Text("\(item.quantity)")
                                .bold()
                        }
                        .padding()
                        .background(Color.yellow.opacity(0.2))
                        .cornerRadius(20)
                        .shadow(radius: 6)
                        .padding(.horizontal)
                    }
                }
                Spacer(minLength: 20)
            }
            
            VStack(spacing: 15) {
                Text("Total: ₱\(totalPrice, specifier: "%.2f")")
                    .font(.title2)
                    .bold()
                
                Button(action: { showStudentInfo = true }) {
                    Text("Proceed")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .foregroundColor(.yellow)
                        .cornerRadius(20)
                        .shadow(radius: 5)
                }
            }
            .padding()
            .sheet(isPresented: $showStudentInfo) {
                StudentInfoView(foodItems: foodItems, totalPrice: totalPrice, transactionType: transactionType)
            }
        }
        .background(Color.black.opacity(0.05).edgesIgnoringSafeArea(.all))
    }
}

// MARK: - Student Info View
struct StudentInfoView: View {
    var foodItems: [FoodItem]
    var totalPrice: Double
    var transactionType: String
    
    @State private var name = ""
    @State private var studentID = ""
    @State private var contact = ""
    @State private var notes = ""
    @State private var paymentType = "Cash"
    
    @State private var showReceipt = false
    @State private var showConfirmPopup = false
    
    let paymentOptions = ["Cash", "GCash", "Debit Card"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Student Info").font(.title).bold()
                
                TextField("Name", text: $name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                TextField("Student ID", text: $studentID)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                if transactionType == "Reservation" {
                    TextField("Contact Number", text: $contact)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    TextField("Notes / Warnings", text: $notes)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Text("Payment policy: Must pick up order. School penalty if not collected!")
                        .font(.caption)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                Picker("Payment Type", selection: $paymentType) {
                    ForEach(paymentOptions, id: \.self) { type in
                        Text(type)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                
                Button(action: { showConfirmPopup = true }) {
                    Text("Confirm")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .foregroundColor(.yellow)
                        .cornerRadius(20)
                        .shadow(radius: 5)
                }
                .alert(isPresented: $showConfirmPopup) {
                    Alert(
                        title: Text("Confirm Order"),
                        message: Text("Are all inputs correct?"),
                        primaryButton: .default(Text("Yes")) { showReceipt = true },
                        secondaryButton: .cancel()
                    )
                }
            }
            .padding()
        }
        .background(Color.yellow.opacity(0.1).edgesIgnoringSafeArea(.all))
        .sheet(isPresented: $showReceipt) {
            ReceiptView(foodItems: foodItems, totalPrice: totalPrice, studentName: name, studentID: studentID, transactionType: transactionType, paymentType: paymentType)
        }
    }
}

// MARK: - Receipt View
struct ReceiptView: View {
    var foodItems: [FoodItem]
    var totalPrice: Double
    var studentName: String
    var studentID: String
    var transactionType: String
    var paymentType: String
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Receipt").font(.largeTitle).bold()
            Text("Transaction: \(transactionType)").font(.headline)
            Text("Student: \(studentName)")
            Text("ID: \(studentID)")
            Text("Payment: \(paymentType)")
            
            ScrollView {
                ForEach(foodItems.filter { $0.quantity > 0 }) { item in
                    HStack {
                        Text("\(item.name) x\(item.quantity)")
                        Spacer()
                        Text("₱\(item.price * Double(item.quantity), specifier: "%.2f")")
                    }
                    .padding()
                    .background(Color.yellow.opacity(0.2))
                    .cornerRadius(15)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
            }
            
            Text("Total: ₱\(totalPrice, specifier: "%.2f")")
                .font(.title2)
                .bold()
            
            Spacer()
        }
        .padding()
        .background(Color.black.opacity(0.05).edgesIgnoringSafeArea(.all))
    }
}