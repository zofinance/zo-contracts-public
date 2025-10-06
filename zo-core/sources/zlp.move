module zo_core::zlp {

    use sui::coin;
    use sui::url;

    use zo_core::rate;
    use zo_core::market::create_market;
    use zo_core::admin::create_admin_cap;

    public struct ZLP has drop {}

    fun init(witness: ZLP, ctx: &mut TxContext) {
        create_admin_cap(ctx);

        let (treasury, metadata) = coin::create_currency(
            witness,
            6,
            b"ZLP",
            b"ZO Perpetuals LP Token",
            b"LP Token for ZO Perpetuals Market",
            option::some(
                url::new_unsafe_from_bytes(b"http://img.zofinance.io/zlp.png")
            ),
            ctx,
        );
        transfer::public_freeze_object(metadata);

        create_market(
            coin::treasury_into_supply(treasury),
            rate::from_percent(5),
            ctx,
        );
    }
}
