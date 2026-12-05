import LeanVerify.Invariants
namespace LeanVerify
theorem partitionx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partitionx_kitMint st amt val = none := by
  simp [partitionx_kitMint, hLock]

theorem partitionx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partitionx_kitUnitCostWei) : partitionx_kitMint st amt val = none := by
  unfold partitionx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem partitionx_kit_zero_owner_rejected (st : ContractState) :
    partitionx_kitAcceptOwner st 0 = none := by
  simp [partitionx_kitAcceptOwner]
end LeanVerify
