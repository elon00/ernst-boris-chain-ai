import LeanVerify.Correctness
namespace LeanVerify
def ernst_boris_chain_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ernst_boris_chain_aiDisburse ernst_boris_chain_aiInitReserve 7 200).isSome = true := by decide
example : ernst_boris_chain_aiDisburse ernst_boris_chain_aiInitReserve 9 200 = none := by decide
example : ernst_boris_chain_aiDisburse ernst_boris_chain_aiInitReserve 7 600 = none := by decide
end LeanVerify
