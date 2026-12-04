import LeanVerify.Invariants
namespace LeanVerify
theorem card_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cardMint st amt val = none := by
  simp [cardMint, hLock]

theorem card_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cardUnitCostWei) : cardMint st amt val = none := by
  unfold cardMint
  simp [Nat.not_le_of_lt hUnder]

theorem card_zero_owner_rejected (st : ContractState) :
    cardAcceptOwner st 0 = none := by
  simp [cardAcceptOwner]
end LeanVerify
