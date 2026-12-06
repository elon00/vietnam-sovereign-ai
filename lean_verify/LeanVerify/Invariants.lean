import LeanVerify.Transitions
namespace LeanVerify
def vietnam_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vietnam_sovereign_aiQuotaCap
end LeanVerify
