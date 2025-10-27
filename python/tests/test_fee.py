import pytest
from subscription.fee import calculate_subscription_fee

@pytest.mark.parametrize(
    "plan, has_extra_storage, expected_fee",
    [
        # Basic plan
        ("basic", False, 1050.0),
        ("basic", True, 1575.0),

        # Standard plan
        ("standard", False, 2100.0),
        ("standard", True, 2625.0),

        # Premium plan
        ("premium", False, 3150.0),
        ("premium", True, 3675.0),

        # Invalid plan
        ("invalid", False, 1050.0),
        ("invalid", True, 1575.0),

        # Edge cases
        (None, False, 1050.0),
        (None, True, 1575.0),
        ("", False, 1050.0),
        ("", True, 1575.0),
    ]
)
def test_calculate_subscription_fee(plan, has_extra_storage, expected_fee):
    assert calculate_subscription_fee(plan, has_extra_storage) == expected_fee
