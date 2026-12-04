import LeanVerify.Correctness
namespace LeanVerify
def crestmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crestmMint crestmInit 2 (2 * crestmUnitCostWei)).isSome = true := by decide
example : crestmMint { crestmInit with locked := 2 } 1 crestmUnitCostWei = none := by decide
example : crestmAcceptOwner crestmInit 0 = none := by decide
end LeanVerify
