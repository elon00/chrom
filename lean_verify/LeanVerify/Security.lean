import LeanVerify.Invariants
namespace LeanVerify
theorem chrom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chromMint st amt val = none := by
  simp [chromMint, hLock]

theorem chrom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chromUnitCostWei) : chromMint st amt val = none := by
  unfold chromMint
  simp [Nat.not_le_of_lt hUnder]

theorem chrom_zero_owner_rejected (st : ContractState) :
    chromAcceptOwner st 0 = none := by
  simp [chromAcceptOwner]
end LeanVerify
