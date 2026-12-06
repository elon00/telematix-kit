import LeanVerify.Invariants
namespace LeanVerify
theorem telematix_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telematix_kitMint st amt val = none := by
  simp [telematix_kitMint, hLock]

theorem telematix_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telematix_kitUnitCostWei) : telematix_kitMint st amt val = none := by
  unfold telematix_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem telematix_kit_zero_owner_rejected (st : ContractState) :
    telematix_kitAcceptOwner st 0 = none := by
  simp [telematix_kitAcceptOwner]
end LeanVerify
