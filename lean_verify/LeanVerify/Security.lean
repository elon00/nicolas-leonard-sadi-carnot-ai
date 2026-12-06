import LeanVerify.Invariants
namespace LeanVerify
theorem nicolas_leonard_sadi_carnot_ai_curve_price_nonzero (supply : Nat) :
    nicolas_leonard_sadi_carnot_aiCurvePrice supply > 0 := by
  unfold nicolas_leonard_sadi_carnot_aiCurvePrice nicolas_leonard_sadi_carnot_aiInitialPrice
  omega

theorem nicolas_leonard_sadi_carnot_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : nicolas_leonard_sadi_carnot_aiDisburse st caller amt = none := by
  simp [nicolas_leonard_sadi_carnot_aiDisburse, hAuth]

theorem nicolas_leonard_sadi_carnot_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : nicolas_leonard_sadi_carnot_aiDisburse st caller amt = none := by
  unfold nicolas_leonard_sadi_carnot_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
