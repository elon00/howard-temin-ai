import LeanVerify.Correctness
namespace LeanVerify
def howard_temin_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (howard_temin_aiDisburse howard_temin_aiInitReserve 7 200).isSome = true := by decide
example : howard_temin_aiDisburse howard_temin_aiInitReserve 9 200 = none := by decide
example : howard_temin_aiDisburse howard_temin_aiInitReserve 7 600 = none := by decide
end LeanVerify
