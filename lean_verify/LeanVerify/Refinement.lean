import LeanVerify.Correctness
namespace LeanVerify
def validTxId52 : String := "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
def goodObs : AlgorandTxObservation :=
  { txId := validTxId52, confirmedRound := 50000001, assetId := 31566704, receiverMatchesOfficial := true, amountMicroUsdc := 5000 }
example : verifyAlgorandX402 [] goodObs = true := by decide
example : verifyAlgorandX402 [validTxId52] goodObs = false := by decide
example : verifyAlgorandX402 [] { goodObs with amountMicroUsdc := 4999 } = false := by decide
end LeanVerify
