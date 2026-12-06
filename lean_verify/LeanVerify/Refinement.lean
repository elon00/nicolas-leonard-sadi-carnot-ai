import LeanVerify.Correctness
namespace LeanVerify
def nicolas_leonard_sadi_carnot_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (nicolas_leonard_sadi_carnot_aiDisburse nicolas_leonard_sadi_carnot_aiInitReserve 7 200).isSome = true := by decide
example : nicolas_leonard_sadi_carnot_aiDisburse nicolas_leonard_sadi_carnot_aiInitReserve 9 200 = none := by decide
example : nicolas_leonard_sadi_carnot_aiDisburse nicolas_leonard_sadi_carnot_aiInitReserve 7 600 = none := by decide
end LeanVerify
