import LeanVerify.Invariants
namespace LeanVerify
theorem memx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : memxMint st amt val = none := by
  simp [memxMint, hLock]

theorem memx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * memxUnitCostWei) : memxMint st amt val = none := by
  unfold memxMint
  simp [Nat.not_le_of_lt hUnder]

theorem memx_zero_owner_rejected (st : ContractState) :
    memxAcceptOwner st 0 = none := by
  simp [memxAcceptOwner]
end LeanVerify
