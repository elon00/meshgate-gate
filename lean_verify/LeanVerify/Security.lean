import LeanVerify.Invariants
namespace LeanVerify
theorem meshgate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshgate_gateMint st amt val = none := by
  simp [meshgate_gateMint, hLock]

theorem meshgate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshgate_gateUnitCostWei) : meshgate_gateMint st amt val = none := by
  unfold meshgate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshgate_gate_zero_owner_rejected (st : ContractState) :
    meshgate_gateAcceptOwner st 0 = none := by
  simp [meshgate_gateAcceptOwner]
end LeanVerify
