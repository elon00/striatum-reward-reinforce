import LeanVerify.Transitions
namespace LeanVerify
def striatum_reward_reinforceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= striatum_reward_reinforceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
