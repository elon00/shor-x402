import LeanVerify.Invariants
namespace LeanVerify
theorem shor_x402_no_replay (cache : List String) (obs : AlgorandTxObservation)
    (hSeen : cache.contains obs.txId = true) :
    verifyAlgorandX402 cache obs = false := by
  unfold verifyAlgorandX402
  have hNot : (!(cache.contains obs.txId)) = false := by rw [hSeen]; rfl
  rw [hNot]
  simp

theorem shor_x402_rejects_underpayment (cache : List String) (obs : AlgorandTxObservation)
    (hUnder : obs.amountMicroUsdc < minRequiredMicroUsdc) :
    verifyAlgorandX402 cache obs = false := by
  unfold verifyAlgorandX402
  have hFalse : decide (obs.amountMicroUsdc >= minRequiredMicroUsdc) = false := by
    simp [Nat.not_le_of_lt hUnder]
  simp [hFalse]

theorem shor_x402_rejects_wrong_asa (cache : List String) (obs : AlgorandTxObservation)
    (hWrongAsa : obs.assetId != usdcAsaMainnet) :
    verifyAlgorandX402 cache obs = false := by
  unfold verifyAlgorandX402
  have hNeq : (obs.assetId == usdcAsaMainnet) = false := by
    cases h : (obs.assetId == usdcAsaMainnet)
    · rfl
    · exfalso; revert hWrongAsa; simp [bne, h]
  simp [hNeq]
end LeanVerify
