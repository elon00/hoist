import LeanVerify.Invariants
namespace LeanVerify
theorem hoist_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hoistMint st amt val = none := by
  simp [hoistMint, hLock]

theorem hoist_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hoistUnitCostWei) : hoistMint st amt val = none := by
  unfold hoistMint
  simp [Nat.not_le_of_lt hUnder]

theorem hoist_zero_owner_rejected (st : ContractState) :
    hoistAcceptOwner st 0 = none := by
  simp [hoistAcceptOwner]
end LeanVerify
