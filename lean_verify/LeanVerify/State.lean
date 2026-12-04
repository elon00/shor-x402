import LeanVerify.Types
namespace LeanVerify
structure AlgorandTxObservation where
  txId : String
  confirmedRound : Nat
  assetId : Nat
  receiverMatchesOfficial : Bool
  amountMicroUsdc : Nat
  deriving Repr, DecidableEq
end LeanVerify
