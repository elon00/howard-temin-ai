import LeanVerify.Transitions
namespace LeanVerify
def howard_temin_aiCurvePrice (supply : Nat) : Nat :=
  howard_temin_aiInitialPrice + howard_temin_aiSlope * supply
end LeanVerify
