import LeanVerify.Invariants
namespace LeanVerify
theorem crestm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crestmMint st amt val = none := by
  simp [crestmMint, hLock]

theorem crestm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crestmUnitCostWei) : crestmMint st amt val = none := by
  unfold crestmMint
  simp [Nat.not_le_of_lt hUnder]

theorem crestm_zero_owner_rejected (st : ContractState) :
    crestmAcceptOwner st 0 = none := by
  simp [crestmAcceptOwner]
end LeanVerify
