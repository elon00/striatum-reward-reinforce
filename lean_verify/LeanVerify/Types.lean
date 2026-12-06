-- Grounded in striatum-reward-reinforce (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def striatum_reward_reinforceUnitCostWei : Nat := 100000
def striatum_reward_reinforceMaxCap : Nat := 10000
def striatum_reward_reinforceDecimals : Nat := 18
inductive StriatumRewardReinforceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
