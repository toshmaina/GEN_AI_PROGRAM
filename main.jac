import contact_manager as manager;

def main() -> None {
    print("📞 Welcome to Jaclang Contact Book!");
    while True {
        print("\nMenu:");
        print("1. Add Contact");
        print("2. List Contacts");
        print("3. Search Contact");
        print("4. Delete Contact");
        print("5. Exit");
        choice = input("Choose an option: ");
        
        if choice == "1" {
            name = input("Name: ");
            phone = input("Phone: ");
            email = input("Email: ");
            manager.add_contact(name, phone, email);
        } elif choice == "2" {
           manager. list_contacts();
        } elif choice == "3" {
            name = input("Search name: ");
            manager.search_contact(name);
        } elif choice == "4" {
            name = input("Name to delete: ");
            manager.delete_contact(name);
        } elif choice == "5" {
            print("👋 Goodbye!");
            break;
        } else {
            print("Invalid choice. Try again.");
        }
    }
}

# Run when script is executed
with entry {
    main();
}