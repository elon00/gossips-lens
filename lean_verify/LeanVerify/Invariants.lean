import LeanVerify.Transitions
namespace LeanVerify
def gossips_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gossips_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
