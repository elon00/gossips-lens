import LeanVerify.Invariants
namespace LeanVerify
theorem gossips_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gossips_lensMint st amt val = none := by
  simp [gossips_lensMint, hLock]

theorem gossips_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gossips_lensUnitCostWei) : gossips_lensMint st amt val = none := by
  unfold gossips_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem gossips_lens_zero_owner_rejected (st : ContractState) :
    gossips_lensAcceptOwner st 0 = none := by
  simp [gossips_lensAcceptOwner]
end LeanVerify
