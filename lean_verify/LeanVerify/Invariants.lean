import LeanVerify.Transitions
namespace LeanVerify
def slovenia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= slovenia_sovereign_aiQuotaCap
end LeanVerify
