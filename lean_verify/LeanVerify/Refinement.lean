import LeanVerify.Correctness
namespace LeanVerify
def trackzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trackzMint trackzInit 2 (2 * trackzUnitCostWei)).isSome = true := by decide
example : trackzMint { trackzInit with locked := 2 } 1 trackzUnitCostWei = none := by decide
example : trackzAcceptOwner trackzInit 0 = none := by decide
end LeanVerify
