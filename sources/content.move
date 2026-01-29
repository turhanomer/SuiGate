module suigate::content{
  // Content object and basic mint operations

  use sui::object::{Self, UID};
  use sui::tx_context::TxContext;
  use std::string::String;

  public struct Content has key, store {
    id: UID,
    title: String,
    description: String,

    //Walrus id (Blob ID)
    blob_id: UID,
    price: u64,
    creator: address
  }

  // Create new Mint function
  public fun mint_content(title: String, description: String, blob_id: UID, price: u64, ctx: &mut TxContext) : Content{
    Content {
      id: object::new(ctx),
      title,
      description,
      blob_id,
      price,
      creator: ctx.Sender()
    }
  } 
}