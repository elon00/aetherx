import LeanVerify.Correctness
namespace LeanVerify
def aetherxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aetherxMint aetherxInit 2 (2 * aetherxUnitCostWei)).isSome = true := by decide
example : aetherxMint { aetherxInit with locked := 2 } 1 aetherxUnitCostWei = none := by decide
example : aetherxAcceptOwner aetherxInit 0 = none := by decide
end LeanVerify
