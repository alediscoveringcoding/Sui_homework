module counter::counter {
    use sui::object::UID;
    use sui::tx_context::TxContext;
    use sui::transfer;
    use sui::event;

    /// event for the creation of counter
    public struct CounterCreated has copy, drop {
        owner: address,
        object_id: address,
    }

    /// event for increment
    public struct CounterIncremented has copy, drop {
        owner: address,
        object_id: address,
        new_value: u64,
    }

    /// counter =>object
    public struct Counter has key {
        id: UID,
        owner: address,
        value: u64,
    }

    /// creation counter
    public entry fun create_counter(ctx: &mut TxContext) {
        let owner = tx_context::sender(ctx);

        let counter = Counter {
            id: object::new(ctx),
            owner,
            value: 0,
        };

        event::emit(CounterCreated {
            owner,
            object_id: object::uid_to_address(&counter.id),
        });

        transfer::transfer(counter, owner);
    }

    /// increment=>counter
    public entry fun increment(counter: &mut Counter, ctx: &mut TxContext) {
        let sender = tx_context::sender(ctx);
        if (sender != counter.owner) {
            abort 0x1;
        };

        counter.value = counter.value + 1;

        event::emit(CounterIncremented {
            owner: sender,
            object_id: object::uid_to_address(&counter.id),
            new_value: counter.value,
        });
    }

    /// Citire valoare
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }
}