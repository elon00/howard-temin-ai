import LeanVerify.Invariants
namespace LeanVerify
theorem howard_temin_ai_curve_price_nonzero (supply : Nat) :
    howard_temin_aiCurvePrice supply > 0 := by
  unfold howard_temin_aiCurvePrice howard_temin_aiInitialPrice
  omega

theorem howard_temin_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : howard_temin_aiDisburse st caller amt = none := by
  simp [howard_temin_aiDisburse, hAuth]

theorem howard_temin_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : howard_temin_aiDisburse st caller amt = none := by
  unfold howard_temin_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
