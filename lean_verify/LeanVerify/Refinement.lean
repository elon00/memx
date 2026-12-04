import LeanVerify.Correctness
namespace LeanVerify
def memxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (memxMint memxInit 2 (2 * memxUnitCostWei)).isSome = true := by decide
example : memxMint { memxInit with locked := 2 } 1 memxUnitCostWei = none := by decide
example : memxAcceptOwner memxInit 0 = none := by decide
end LeanVerify
