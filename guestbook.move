module guestbook::guestbook;

use std::string::String;

// guestbook unde diferite persoane pot sa lase un mesaj si sa stocheze informatiile

public struct Message has store {
    content: String,
    sender: address,
}

public struct Guestbook has key {
    id: UID,
    no_of_messages: u64,
    messages: vector<Message>, // nu poti folosi o structura in interiorul unei structuri care are key fara store
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        //nou obiect de tip Guestbook cu campurile initializate
        id: object::new(ctx),
        no_of_messages: 0,
        messages: vector::empty<Message>(),
    };

    sui::transfer::share_object(guestbook);
}

public fun add_message(guestbook: &mut Guestbook, message: Message) {
    guestbook.no_of_messages = guestbook.no_of_messages + 1;
    guestbook.messages.push_back(message);
}

//returneza obiect de tip message
public fun create_message(content: String, ctx: &mut TxContext): Message {
    Message {
        content,
        sender: ctx.sender(),
    }
}

// functiile (add_message ; create_message) astea se folosesc mai departe in sui client ptb -> unde trebuie introduse id ul din client publish si pachetul 
// add_message va primi id ul in care voi trimite si un mesaj 
// create_message va primi pachetul 