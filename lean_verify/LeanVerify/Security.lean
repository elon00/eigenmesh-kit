import LeanVerify.Invariants
namespace LeanVerify
theorem eigenmesh_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eigenmesh_kitMint st amt val = none := by
  simp [eigenmesh_kitMint, hLock]

theorem eigenmesh_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eigenmesh_kitUnitCostWei) : eigenmesh_kitMint st amt val = none := by
  unfold eigenmesh_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem eigenmesh_kit_zero_owner_rejected (st : ContractState) :
    eigenmesh_kitAcceptOwner st 0 = none := by
  simp [eigenmesh_kitAcceptOwner]
end LeanVerify
