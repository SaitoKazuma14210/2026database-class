SELECT
    store.store_id,
    store.manager_staff_id,
    store.address_id,
    store.last_update,
    address.address,
    address.address2,
    address.district,
    address.city_id,
    address.postal_code,
    address.phone,
    address.last_update
FROM store JOIN address ON store.address_id = address.address_id;