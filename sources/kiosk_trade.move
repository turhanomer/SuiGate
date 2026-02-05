module suigate::kiosk_trade {
    use sui::tx_context::{Self, TxContext};
    use sui::object::{Self, UID};
    use sui::transfer_policy::{Self, TransferPolicy, TransferPolicyCap, TransferRequest};
    use sui::kiosk::{Self, Kiosk, KioskOwnerCap};
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;
    use suigate::content::Content;

    // ERROR CODES
    const ENotAuthorized: u64 = 0;

    public struct AdminCap has key, store { id: UID }

    fun init(ctx: &mut TxContext) {
        let admin_cap = AdminCap { id: object::new(ctx) };
        transfer::transfer(admin_cap, tx_context::sender(ctx));
    }

    public fun create_policy(
        _admin: &AdminCap, 
        publisher: &sui::package::Publisher, 
        ctx: &mut TxContext
    ) : (TransferPolicy<Content>, TransferPolicyCap<Content>) {
        transfer_policy::new<Content>(publisher, ctx)
    }

    public fun place_and_list(
        kiosk: &mut Kiosk,
        cap: &KioskOwnerCap,
        item: Content,
        price: u64,
    ) {
        let item_id = object::id(&item);
        kiosk::place(kiosk, cap, item);
        kiosk::list<Content>(kiosk, cap, item_id, price);
    }

    public fun confirm_transfer(
        policy: &TransferPolicy<Content>,
        request: TransferRequest<Content>,
    ) {
        transfer_policy::confirm_request(policy, request);
    }

    public fun pay_and_confirm(
        policy: &TransferPolicy<Content>,
        request: TransferRequest<Content>,
        payment: Coin<SUI>,
        creator_address: address,
    ) {
        transfer::public_transfer(payment, creator_address);
        transfer_policy::confirm_request(policy, request);
    }

    public fun place_in_kiosk(kiosk: &mut Kiosk, cap: &KioskOwnerCap, item: Content) {
        kiosk::place(kiosk, cap, item);
    }

    public fun list_content(kiosk: &mut Kiosk, cap: &KioskOwnerCap, item_id: object::ID, price: u64) {
        kiosk::list<Content>(kiosk, cap, item_id, price);
    }
}