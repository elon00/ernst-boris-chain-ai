import LeanVerify.Transitions
namespace LeanVerify
def ernst_boris_chain_aiCurvePrice (supply : Nat) : Nat :=
  ernst_boris_chain_aiInitialPrice + ernst_boris_chain_aiSlope * supply
end LeanVerify
