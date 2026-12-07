import LeanVerify.Transitions
namespace LeanVerify
def gambia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= gambia_sovereign_aiQuotaCap
end LeanVerify
