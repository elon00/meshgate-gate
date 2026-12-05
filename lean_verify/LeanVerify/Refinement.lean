import LeanVerify.Correctness
namespace LeanVerify
def meshgate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshgate_gateMint meshgate_gateInit 2 (2 * meshgate_gateUnitCostWei)).isSome = true := by decide
example : meshgate_gateMint { meshgate_gateInit with locked := 2 } 1 meshgate_gateUnitCostWei = none := by decide
example : meshgate_gateAcceptOwner meshgate_gateInit 0 = none := by decide
end LeanVerify
