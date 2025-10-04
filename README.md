# 📞 Jaclang Contact Book Documentation

## Overview

A simple command-line contact management system built with Jaclang. This application allows users to add, list, search, and delete contacts, with data persisted in a JSON file.

## Features

- ✅ Add new contacts with name, phone, and email
- 📒 List all contacts
- 🔍 Search contacts by name
- 🗑️ Delete contacts
- 💾 Persistent storage using JSON

## Project Structure

```
contact-book/
├── main.jac              # Main application entry point and UI
├── contact_manager.jac   # Contact management logic and data operations
└── contacts.json         # Auto-generated data storage file
```

## Requirements

- Jaclang runtime environment
- Python 3.x (for standard library dependencies)

## Installation

1. Ensure Jaclang is installed on your system
2. Clone or download the project files
3. Navigate to the project directory

```bash
cd contact-book
```

## Usage

Run the application using the Jaclang interpreter:

```bash
jac run main.jac
```

### Menu Options

When you run the application, you'll see an interactive menu:

```
📞 Welcome to Jaclang Contact Book!

Menu:
1. Add Contact
2. List Contacts
3. Search Contact
4. Delete Contact
5. Exit
```

#### 1. Add Contact
Prompts for name, phone number, and email address to create a new contact.

**Example:**
```
Choose an option: 1
Name: John Doe
Phone: +1234567890
Email: john@example.com
✅ Added contact: John Doe
```

#### 2. List Contacts
Displays all saved contacts in a formatted list.

**Example:**
```
📒 Contact List:
- John Doe | +1234567890 | john@example.com
- Jane Smith | +0987654321 | jane@example.com
```

#### 3. Search Contact
Searches for contacts by name (case-insensitive partial match).

**Example:**
```
Search name: john
🔍 Search Results:
- John Doe | +1234567890 | john@example.com
```

#### 4. Delete Contact
Removes a contact by exact name match (case-insensitive).

**Example:**
```
Name to delete: John Doe
🗑️ Deleted contact: John Doe
```

#### 5. Exit
Closes the application.

## File Descriptions

### main.jac

The main entry point of the application. Handles:
- User interface and menu display
- User input processing
- Calling appropriate contact management functions

**Key Functions:**
- `main()` - Main application loop that displays menu and processes user choices

### contact_manager.jac

Contains all contact management logic and data persistence operations.

**Data Structure:**
```jac
obj Contact {
    has name: str;
    has phone: str;
    has email: str;
}
```

**Key Functions:**

- `load_contacts() -> list`
  - Loads contacts from the JSON file
  - Returns empty list if file doesn't exist or is corrupted
  - Handles JSON parsing errors gracefully

- `save_contacts(contacts: list) -> None`
  - Saves the contact list to the JSON file
  - Formats JSON with 2-space indentation for readability

- `add_contact(name: str, phone: str, email: str) -> None`
  - Adds a new contact to the database
  - Automatically saves changes

- `list_contacts() -> None`
  - Displays all contacts in formatted output
  - Shows message if no contacts exist

- `search_contact(name: str) -> None`
  - Performs case-insensitive partial name search
  - Displays all matching contacts

- `delete_contact(name: str) -> None`
  - Removes contact by exact name match (case-insensitive)
  - Shows error if contact not found

## Data Storage

Contacts are stored in `contacts.json` with the following format:

```json
[
  {
    "name": "John Doe",
    "phone": "+1234567890",
    "email": "john@example.com"
  },
  {
    "name": "Jane Smith",
    "phone": "+0987654321",
    "email": "jane@example.com"
  }
]
```

## Error Handling

The application includes robust error handling for:
- Empty or corrupted JSON files
- Missing data file (automatically creates on first use)
- Invalid menu choices
- Contact not found during search/delete operations

## Jaclang Syntax Highlights

This project demonstrates several Jaclang features:

- **Module imports**: `import:py json;` - Python library integration
- **Object definitions**: `obj Contact` with `has` attributes
- **Functions**: Defined with `can` keyword
- **Global variables**: Declared with `glob`
- **Type hints**: Strong typing for function parameters and return values
- **Entry point**: `with entry { main(); }` - Proper program initialization

## Troubleshooting

### JSON Decode Error
If you encounter a JSON decode error when loading contacts:
- The `contacts.json` file may be corrupted or empty
- Delete the file and restart the application: `rm contacts.json`
- The application will create a fresh file automatically

### Module Import Errors
Ensure you're using the correct import syntax:
```jac
import:py json;
import:py os;
```

### No Contacts Displayed
- Check if `contacts.json` exists in the project directory
- Verify the file contains valid JSON
- Try adding a new contact to reinitialize the file

## Future Enhancements

Potential improvements for the project:
- Edit existing contacts
- Validate phone numbers and email addresses
- Export contacts to CSV
- Import contacts from external files
- Add contact categories or tags
- Search by phone or email
- Backup and restore functionality

## Contributing

To contribute to this project:
1. Follow Jaclang syntax conventions
2. Add semicolons at the end of statements
3. Use curly braces for code blocks
4. Test all CRUD operations
5. Handle errors gracefully

## License

This project is open source and available for educational purposes.

## Support

For issues related to:
- **Jaclang syntax**: Visit [jac-lang.org](https://www.jac-lang.org/)
- **Project bugs**: Check the error messages and troubleshooting section
- **Feature requests**: Consider implementing them and contributing back!

---

**Version**: 1.0  
**Last Updated**: October 2025  
**Language**: Jaclang