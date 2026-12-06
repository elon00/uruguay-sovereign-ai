import LeanVerify.Transitions
namespace LeanVerify
def uruguay_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= uruguay_sovereign_aiQuotaCap
end LeanVerify
