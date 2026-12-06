import LeanVerify.Invariants
namespace LeanVerify
theorem gambia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : gambia_sovereign_aiExecute st n c sig = none := by
  simp [gambia_sovereign_aiExecute, hP]

theorem gambia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    gambia_sovereign_aiExecute st n c false = none := by
  simp [gambia_sovereign_aiExecute]

theorem gambia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : gambia_sovereign_aiExecute st n c sig = none := by
  unfold gambia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
