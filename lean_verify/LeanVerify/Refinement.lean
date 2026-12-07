import LeanVerify.Correctness
namespace LeanVerify
def striatum_reward_reinforceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (striatum_reward_reinforceMint striatum_reward_reinforceInit 2 (2 * striatum_reward_reinforceUnitCostWei)).isSome = true := by decide
example : striatum_reward_reinforceMint { striatum_reward_reinforceInit with locked := 2 } 1 striatum_reward_reinforceUnitCostWei = none := by decide
example : striatum_reward_reinforceAcceptOwner striatum_reward_reinforceInit 0 = none := by decide
end LeanVerify
