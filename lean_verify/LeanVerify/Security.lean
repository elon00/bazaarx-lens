import LeanVerify.Invariants
namespace LeanVerify
theorem bazaarx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarx_lensMint st amt val = none := by
  simp [bazaarx_lensMint, hLock]

theorem bazaarx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarx_lensUnitCostWei) : bazaarx_lensMint st amt val = none := by
  unfold bazaarx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaarx_lens_zero_owner_rejected (st : ContractState) :
    bazaarx_lensAcceptOwner st 0 = none := by
  simp [bazaarx_lensAcceptOwner]
end LeanVerify
