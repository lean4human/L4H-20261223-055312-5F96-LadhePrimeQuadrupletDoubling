import SparseWitnesses
import ExtensionOnly

namespace LadheExtension

open scoped Classical

theorem combined_range (p : ℕ) (hp : quadStart p)
    (h₄ : 4 ≤ (@Finset.filter ℕ quadStart
      (fun q => Classical.propDecidable (quadStart q)) (Finset.range p)).card)
    (hi : p < 10994630183036486366172841778557435113120) :
    1 ≤ (quadWindow p).card := by
  by_cases lo : 343582193219890198942901305580244007080 ≤ p
  · exact checked_window p hp lo hi
  rw [classical_filter_eq] at h₄
  have hp191 := (at_least_four_iff hp).mp h₄
  have hp821 := start_after_four_ge_821 hp hp191
  have wheel := LadheExtension.quad_wheel hp (by omega)
  obtain ⟨k, hk, hhi, hq⟩ :=
    SparseWitnesses.dyadic_finite (p/30) (by omega) (by omega)
  apply Finset.card_pos.mpr
  refine ⟨30*k+11, ?_⟩
  have hlt : 30*k+11 < 2*(p+8) := by omega
  have hgt : p+8 < 30*k+11 := by omega
  have hmem : 30*k+11 < 2*(p+8) ∧ p+8 < 30*k+11 ∧ quadStart (30*k+11) :=
    ⟨hlt, hgt, hq⟩
  simpa only [quadWindow, Finset.mem_filter, Finset.mem_range] using hmem

theorem verified_133_on_frozen_target (p : ℕ) (hp : quadStart p)
    (h₄ : 4 ≤ (@Finset.filter ℕ quadStart
      (fun q => Classical.propDecidable (quadStart q)) (Finset.range p)).card)
    (hi : p < 2^133) : 1 ≤ (quadWindow p).card := by
  apply combined_range p hp h₄
  exact hi.trans (by decide)

end LadheExtension

#print axioms LadheExtension.combined_range
#print axioms LadheExtension.verified_133_on_frozen_target
