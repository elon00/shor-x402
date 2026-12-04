import LeanVerify.Transitions
namespace LeanVerify
def validX402Settlement (cache : List String) (obs : AlgorandTxObservation) : Prop :=
  obs.txId.length = algorandTxIdLen ∧
  !(cache.contains obs.txId) ∧
  obs.confirmedRound > 0 ∧
  obs.assetId = usdcAsaMainnet ∧
  obs.receiverMatchesOfficial = true ∧
  obs.amountMicroUsdc >= minRequiredMicroUsdc
end LeanVerify
