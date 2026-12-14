/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionDerivative
import ABCFlow.RationalInterval

/-!
# Exact finite subdivision of every source-square point

Closed rational cells cover the complete square, including every cell
boundary. Cell parameters are translations of the original parameters,
so the original section-direction derivatives are unchanged.
-/

set_option autoImplicit false

namespace ABCFlow.SourceGrid

def radius (n : ℕ) : ℚ := 1 / n

def center (n : ℕ) (i : Fin n) : ℚ := -1 + (2 * (i : ℚ) + 1) / n

def interval (n : ℕ) (i : Fin n) : RationalInterval :=
  ⟨center n i - radius n, center n i + radius n⟩

theorem mem_iff {n : ℕ} (hn : 0 < n) (i : Fin n) (x : ℝ) :
    x ∈ interval n i ↔ (i : ℝ) ≤ (x + 1) * n / 2 ∧ (x + 1) * n / 2 ≤ (i : ℝ) + 1 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hlo : ((center n i - radius n : ℚ) : ℝ) = -1 + 2 * (i : ℝ) / n := by
    simp only [center, radius]
    push_cast
    ring
  have hhi : ((center n i + radius n : ℚ) : ℝ) = -1 + 2 * ((i : ℝ) + 1) / n := by
    simp only [center, radius]
    push_cast
    ring
  change ((center n i - radius n : ℚ) : ℝ) ≤ x ∧ x ≤ ((center n i + radius n : ℚ) : ℝ) ↔ _
  rw [hlo, hhi]
  constructor
  · rintro ⟨hl, hu⟩
    constructor
    · have h := (div_le_iff₀ hn').mp (show 2 * (i : ℝ) / n ≤ x + 1 by linarith)
      nlinarith
    · have h := (le_div_iff₀ hn').mp (show x + 1 ≤ 2 * ((i : ℝ) + 1) / n by linarith)
      nlinarith
  · rintro ⟨hl, hu⟩
    constructor
    · have h : 2 * (i : ℝ) / n ≤ x + 1 := (div_le_iff₀ hn').mpr (by nlinarith)
      linarith
    · have h : x + 1 ≤ 2 * ((i : ℝ) + 1) / n := (le_div_iff₀ hn').mpr (by nlinarith)
      linarith

/-- Every point of the closed source interval belongs to a finite cell. -/
theorem exists_mem {n : ℕ} (hn : 0 < n) {x : ℝ} (hx : x ∈ Set.Icc (-1) 1) :
    ∃ i : Fin n, x ∈ interval n i := by
  let y : ℝ := (x + 1) * n / 2
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hy0 : 0 ≤ y := by
    dsimp [y]
    exact div_nonneg (mul_nonneg (by linarith [hx.1]) hn'.le) (by norm_num)
  have hyn : y ≤ n := by dsimp [y]; nlinarith [hx.2]
  by_cases he : y = n
  · let i : Fin n := ⟨n - 1, by omega⟩
    refine ⟨i, (mem_iff hn i x).mpr ?_⟩
    have hi : (i : ℝ) + 1 = n := by
      change ((n - 1 : ℕ) : ℝ) + 1 = n
      exact_mod_cast Nat.sub_add_cancel (show 1 ≤ n by omega)
    change (i : ℝ) ≤ y ∧ y ≤ (i : ℝ) + 1
    rw [he]
    constructor <;> linarith
  · have hylt : y < n := lt_of_le_of_ne hyn he
    have hfloor : Nat.floor y < n := (Nat.floor_lt hy0).mpr hylt
    let i : Fin n := ⟨Nat.floor y, hfloor⟩
    exact ⟨i, (mem_iff hn i x).mpr ⟨Nat.floor_le hy0, (Nat.lt_floor_add_one y).le⟩⟩

theorem mem_bounds {n : ℕ} (hn : 0 < n) {i : Fin n} {x : ℝ} (hx : x ∈ interval n i) :
    x ∈ Set.Icc (-1) 1 := by
  have hh := (mem_iff hn i x).mp hx
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hi0 : (0 : ℝ) ≤ i := by positivity
  have hin : (i : ℝ) + 1 ≤ n := by exact_mod_cast i.isLt
  constructor <;> nlinarith [hh.1, hh.2]

abbrev Index (n : Fin 2 → ℕ) := (j : Fin 2) → Fin (n j)

def parameterCenter (n : Fin 2 → ℕ) (k : Index n) (j : Fin 2) : ℚ := center (n j) (k j)

def cell (n : Fin 2 → ℕ) (k : Index n) : Set Plane :=
  {v | ∀ j, v j ∈ interval (n j) (k j)}

theorem exists_cell {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) {v : Plane} (hv : v ∈ HSet.square) :
    ∃ k : Index n, v ∈ cell n k := by
  have hh (j : Fin 2) : ∃ k : Fin (n j), v j ∈ interval (n j) k :=
    exists_mem (hn j) ⟨hv.1 j, hv.2 j⟩
  choose k hk using hh
  exact ⟨k, hk⟩

theorem cell_subset_square {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : Index n) :
    cell n k ⊆ HSet.square := by
  intro v hv
  exact ⟨fun j => (mem_bounds (hn j) (hv j)).1, fun j => (mem_bounds (hn j) (hv j)).2⟩

/-- The finite cells cover exactly the source square, including their boundaries. -/
theorem union_cells {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) :
    (⋃ k : Index n, cell n k) = HSet.square := by
  ext v
  simp only [Set.mem_iUnion]
  exact ⟨fun ⟨k, hk⟩ => cell_subset_square hn k hk, exists_cell hn⟩

def offsets (n : Fin 2 → ℕ) (k : Index n) (v : Plane) : Plane :=
  fun j => v j - (parameterCenter n k j : ℝ)

def offsetBox (n : Fin 2 → ℕ) (j : Fin 2) : RationalInterval :=
  ⟨-radius (n j), radius (n j)⟩

theorem offsets_mem {n : Fin 2 → ℕ} {k : Index n} {v : Plane} (hv : v ∈ cell n k) (j : Fin 2) :
    offsets n k v j ∈ offsetBox n j := by
  have hh := hv j
  change ((center (n j) (k j) - radius (n j) : ℚ) : ℝ) ≤ v j ∧
    v j ≤ ((center (n j) (k j) + radius (n j) : ℚ) : ℝ) at hh
  change ((-radius (n j) : ℚ) : ℝ) ≤ v j - (center (n j) (k j) : ℝ) ∧
    v j - (center (n j) (k j) : ℝ) ≤ (radius (n j) : ℝ)
  push_cast at hh ⊢
  constructor <;> linarith [hh.1, hh.2]

theorem chart_recenter (N : HSet) (n : Fin 2 → ℕ) (k : Index n) (v : Plane) :
    N.chart v = N.chart (fun j => (parameterCenter n k j : ℝ)) +
      N.chartDerivative (offsets n k v) := by
  rw [N.chart_eq_affine v, N.chart_eq_affine (fun j => (parameterCenter n k j : ℝ))]
  have he : (fun j => (parameterCenter n k j : ℝ)) + offsets n k v = v := by
    ext j
    simp [offsets]
  rw [add_assoc, ← map_add, he]

end ABCFlow.SourceGrid
