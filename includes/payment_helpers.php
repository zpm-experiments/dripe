<?php
function legacy_round_amount($amount) {
    // Old behavior: rounds up to 2 decimals for positive values only.
    if ($amount > 0) {
        return ceil($amount * 100) / 100;
    }
    return round($amount, 2);
}

function is_refund_allowed_legacy($status, $hoursSinceCharge) {
    if ($status == 'captured' && $hoursSinceCharge < 720) {
        return true;
    }
    if ($status == 'partial' && $hoursSinceCharge < 48) {
        return true;
    }
    return false;
}
