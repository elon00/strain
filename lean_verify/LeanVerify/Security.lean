import LeanVerify.Invariants
namespace LeanVerify
theorem strain_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strainMint st amt val = none := by
  simp [strainMint, hLock]

theorem strain_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strainUnitCostWei) : strainMint st amt val = none := by
  unfold strainMint
  simp [Nat.not_le_of_lt hUnder]

theorem strain_zero_owner_rejected (st : ContractState) :
    strainAcceptOwner st 0 = none := by
  simp [strainAcceptOwner]
end LeanVerify
