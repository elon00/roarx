import LeanVerify.Correctness
namespace LeanVerify
def roarxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (roarxMint roarxInit 2 (2 * roarxUnitCostWei)).isSome = true := by decide
example : roarxMint { roarxInit with locked := 2 } 1 roarxUnitCostWei = none := by decide
example : roarxAcceptOwner roarxInit 0 = none := by decide
end LeanVerify
