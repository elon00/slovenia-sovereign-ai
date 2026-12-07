import LeanVerify.Correctness
namespace LeanVerify
def slovenia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (slovenia_sovereign_aiExecute slovenia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : slovenia_sovereign_aiExecute slovenia_sovereign_aiInitNode 101 5 false = none := by decide
example : slovenia_sovereign_aiExecute { slovenia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
