import LeanVerify.Invariants
namespace LeanVerify
theorem uruguay_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : uruguay_sovereign_aiExecute st n c sig = none := by
  simp [uruguay_sovereign_aiExecute, hP]

theorem uruguay_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    uruguay_sovereign_aiExecute st n c false = none := by
  simp [uruguay_sovereign_aiExecute]

theorem uruguay_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : uruguay_sovereign_aiExecute st n c sig = none := by
  unfold uruguay_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
