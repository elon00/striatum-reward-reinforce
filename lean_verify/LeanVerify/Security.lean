import LeanVerify.Invariants
namespace LeanVerify
theorem striatum_reward_reinforce_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : striatum_reward_reinforceMint st amt val = none := by
  simp [striatum_reward_reinforceMint, hLock]

theorem striatum_reward_reinforce_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * striatum_reward_reinforceUnitCostWei) : striatum_reward_reinforceMint st amt val = none := by
  unfold striatum_reward_reinforceMint
  simp [Nat.not_le_of_lt hUnder]

theorem striatum_reward_reinforce_zero_owner_rejected (st : ContractState) :
    striatum_reward_reinforceAcceptOwner st 0 = none := by
  simp [striatum_reward_reinforceAcceptOwner]
end LeanVerify
