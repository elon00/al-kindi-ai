import LeanVerify.Transitions
namespace LeanVerify
def al_kindi_aiCurvePrice (supply : Nat) : Nat :=
  al_kindi_aiInitialPrice + al_kindi_aiSlope * supply
end LeanVerify
