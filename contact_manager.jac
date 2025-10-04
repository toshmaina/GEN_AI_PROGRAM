import json;
import os;

obj Contact {
    has name: str;
    has phone: str;
    has email: str;
}

# File to store contacts
glob DATA_FILE = "contacts.json";

def load_contacts() -> list {
    if not os.path.exists(DATA_FILE) {
        return [];
    }
    try {
        with open(DATA_FILE, "r") as f {
            content = f.read().strip();
            if not content {
                return [];
            }
            return json.loads(content);
        }
    } except Exception as e {
        print(f"Warning: Could not load contacts file. Starting fresh.");
        return [];
    }
}

def save_contacts(contacts: list) -> None {
    with open(DATA_FILE, "w") as f {
        json.dump(contacts, f, indent=2);
    }
}

def add_contact(name: str, phone: str, email: str) -> None {
    contacts = load_contacts();
    contacts.append({"name": name, "phone": phone, "email": email});
    save_contacts(contacts);
    print(f"✅ Added contact: {name}");
}

def list_contacts() -> None {
    contacts = load_contacts();
    if not contacts {
        print("No contacts found.");
        return;
    }
    print("\n📒 Contact List:");
    for c in contacts {
        print(f"- {c['name']} | {c['phone']} | {c['email']}");
    }
}

def search_contact(name: str) -> None {
    contacts = load_contacts();
    results = [c for c in contacts if name.lower() in c["name"].lower()];
    
    if not results {
        print(f"❌ No contacts found for '{name}'");
        return;
    }
    print("\n🔍 Search Results:");
    for c in results {
        print(f"- {c['name']} | {c['phone']} | {c['email']}");
    }
}

def delete_contact(name: str) -> None {
    contacts = load_contacts();
    updated = [c for c in contacts if c["name"].lower() != name.lower()];
    
    if len(updated) == len(contacts) {
        print(f"❌ Contact '{name}' not found.");
        return;
    }
    save_contacts(updated);
    print(f"🗑️ Deleted contact: {name}");
}