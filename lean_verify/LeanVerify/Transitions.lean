import LeanVerify.State
namespace LeanVerify
def verifyAlgorandX402 (usedTxCache : List String) (obs : AlgorandTxObservation) : Bool :=
  obs.txId.length == algorandTxIdLen &&
  !(usedTxCache.contains obs.txId) &&
  obs.confirmedRound > 0 &&
  obs.assetId == usdcAsaMainnet &&
  obs.receiverMatchesOfficial &&
  obs.amountMicroUsdc >= minRequiredMicroUsdc
end LeanVerify
