import LeanVerify.Invariants
namespace LeanVerify
theorem slovenia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : slovenia_sovereign_aiExecute st n c sig = none := by
  simp [slovenia_sovereign_aiExecute, hP]

theorem slovenia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    slovenia_sovereign_aiExecute st n c false = none := by
  simp [slovenia_sovereign_aiExecute]

theorem slovenia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : slovenia_sovereign_aiExecute st n c sig = none := by
  unfold slovenia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
