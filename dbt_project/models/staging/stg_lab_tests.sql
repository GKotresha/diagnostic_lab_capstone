SELECT

    test_id,
    test_date,

    patient_id,
    patient_name,
    patient_gender,
    patient_age,
    patient_city,
    patient_state,

    doctor_id,
    doctor_name,
    doctor_specialization,

    lab_id,
    lab_name,
    lab_city,

    test_name,
    test_category,

    test_charge,
    discount,
    insurance_covered_amount,

    payment_mode,
    booking_channel,

    test_status,

    net_revenue,

    load_timestamp

FROM {{ source('silver','lab_tests_silver') }}