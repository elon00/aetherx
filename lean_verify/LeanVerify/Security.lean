import LeanVerify.Invariants
namespace LeanVerify
theorem aetherx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aetherxMint st amt val = none := by
  simp [aetherxMint, hLock]

theorem aetherx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aetherxUnitCostWei) : aetherxMint st amt val = none := by
  unfold aetherxMint
  simp [Nat.not_le_of_lt hUnder]

theorem aetherx_zero_owner_rejected (st : ContractState) :
    aetherxAcceptOwner st 0 = none := by
  simp [aetherxAcceptOwner]
end LeanVerify
