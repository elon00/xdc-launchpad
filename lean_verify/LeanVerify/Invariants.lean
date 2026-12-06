import LeanVerify.Transitions
namespace LeanVerify
def xdc_launchpadSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= xdc_launchpadMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
