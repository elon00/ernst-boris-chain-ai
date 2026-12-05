import LeanVerify.Invariants
namespace LeanVerify
theorem ernst_boris_chain_ai_curve_price_nonzero (supply : Nat) :
    ernst_boris_chain_aiCurvePrice supply > 0 := by
  unfold ernst_boris_chain_aiCurvePrice ernst_boris_chain_aiInitialPrice
  omega

theorem ernst_boris_chain_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ernst_boris_chain_aiDisburse st caller amt = none := by
  simp [ernst_boris_chain_aiDisburse, hAuth]

theorem ernst_boris_chain_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ernst_boris_chain_aiDisburse st caller amt = none := by
  unfold ernst_boris_chain_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
