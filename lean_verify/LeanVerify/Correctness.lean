import LeanVerify.Security
namespace LeanVerify
theorem striatum_reward_reinforce_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : striatum_reward_reinforceMint st amt val = some st') :
    st'.totalSupply <= striatum_reward_reinforceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold striatum_reward_reinforceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem striatum_reward_reinforce_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : striatum_reward_reinforceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold striatum_reward_reinforceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
