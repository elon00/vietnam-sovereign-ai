import LeanVerify.Invariants
namespace LeanVerify
theorem vietnam_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vietnam_sovereign_aiExecute st n c sig = none := by
  simp [vietnam_sovereign_aiExecute, hP]

theorem vietnam_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vietnam_sovereign_aiExecute st n c false = none := by
  simp [vietnam_sovereign_aiExecute]

theorem vietnam_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vietnam_sovereign_aiExecute st n c sig = none := by
  unfold vietnam_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
