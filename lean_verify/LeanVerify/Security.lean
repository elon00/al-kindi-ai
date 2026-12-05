import LeanVerify.Invariants
namespace LeanVerify
theorem al_kindi_ai_curve_price_nonzero (supply : Nat) :
    al_kindi_aiCurvePrice supply > 0 := by
  unfold al_kindi_aiCurvePrice al_kindi_aiInitialPrice
  omega

theorem al_kindi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : al_kindi_aiDisburse st caller amt = none := by
  simp [al_kindi_aiDisburse, hAuth]

theorem al_kindi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : al_kindi_aiDisburse st caller amt = none := by
  unfold al_kindi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
