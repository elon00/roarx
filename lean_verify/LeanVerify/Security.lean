import LeanVerify.Invariants
namespace LeanVerify
theorem roarx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : roarxMint st amt val = none := by
  simp [roarxMint, hLock]

theorem roarx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * roarxUnitCostWei) : roarxMint st amt val = none := by
  unfold roarxMint
  simp [Nat.not_le_of_lt hUnder]

theorem roarx_zero_owner_rejected (st : ContractState) :
    roarxAcceptOwner st 0 = none := by
  simp [roarxAcceptOwner]
end LeanVerify
