module suigate::kiosk_trade{
  //Kiosk, listing, and royalty logic

  use sui::kiosk::{Self,Kiosk, KioskOwnerCap};
  use sui::transfer_policy::{Self, TransferPolicy, TransferPolicyCap};
  use suigate::content::Content;
  use sui::kiosk::place;

  //ERROR CODE
  const ENotAuthorized: u64 = 0;

  public struct AdminCap has key, store {id: UID}

  fun init(ctx: &mut TxContext) {
    let admin_cap = AdminCap {id: object::new(ctx)};
    transfer::transfer(admin_cap, tx_context::sender(ctx));
  }

  //Create a Transfer Policy
  public fun create_policy(_adin: &AdminCap, publisher: &sui::package::Publisher, ctx: &mut TxContext) : (TransferPolicy<Content>, TransferPolicyCap<Content>) {transfer_policy::new<Content>(publisher, ctx)}

  public fun place_in_kiosk(kiosk: &mut Kiosk, cap: &KioskOwnerCap, item: Content) {
    kiosk::place(kiosk, cap, item)
  }

  public fun list_content(kiosk: &mut Kiosk, cap: &KioskOwnerCap, item_id: object::ID, price: u64){
    kiosk::list<Content>(kiosk, cap, item_id, price);
  }
}