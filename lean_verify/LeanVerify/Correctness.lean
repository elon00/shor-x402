import LeanVerify.Security
namespace LeanVerify
theorem shor_x402_soundness (cache : List String) (obs : AlgorandTxObservation)
    (hOk : verifyAlgorandX402 cache obs = true) :
    validX402Settlement cache obs := by
  unfold verifyAlgorandX402 at hOk
  simp only [Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true', decide_eq_true_eq] at hOk
  rcases hOk with ⟨⟨⟨⟨⟨hLen, hCache⟩, hRound⟩, hAsa⟩, hRecv⟩, hAmt⟩
  exact ⟨hLen, by rw [hCache]; rfl, hRound, hAsa, hRecv, hAmt⟩
end LeanVerify
