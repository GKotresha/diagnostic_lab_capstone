{% snapshot lab_tests_snapshot %}

{{
    config(

        target_schema='snapshots',

        unique_key='test_id',

        strategy='check',

        check_cols=[
            'patient_name',
            'doctor_name',
            'lab_name',
            'test_name',
            'test_status',
            'test_charge',
            'discount',
            'insurance_covered_amount'
        ]

    )
}}

select *

from {{ source('silver','lab_tests_silver') }}

{% endsnapshot %}