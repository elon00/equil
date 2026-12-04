import LeanVerify.Correctness
namespace LeanVerify
def equilInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (equilMint equilInit 2 (2 * equilUnitCostWei)).isSome = true := by decide
example : equilMint { equilInit with locked := 2 } 1 equilUnitCostWei = none := by decide
example : equilAcceptOwner equilInit 0 = none := by decide
end LeanVerify
