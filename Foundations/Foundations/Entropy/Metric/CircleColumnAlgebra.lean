/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGridRefinement
import Foundations.Entropy.Metric.CircleGridGeneration
import Foundations.Entropy.Metric.AlgebraApproximation
import Mathlib.MeasureTheory.MeasurableSpace.Prod
import Foundations.Entropy.Metric.CircleNameApproximation

/-! A generating rectangle algebra with arbitrary measurable base columns.
No countability or standard-Borel hypothesis is placed on the base. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.CircleGrid
variable {X : Type*} [MeasurableSpace X]
variable (δ : ℝ) [Fact (0 < δ)]

def columnSet (m : ℕ) (hm : 0 < m) (A : Fin m → Set X) : Set (X × AddCircle δ) :=
  {z | z.1 ∈ A (quantize δ m hm z.2)}

theorem columnSet_eq_union (m : ℕ) (hm : 0 < m) (A : Fin m → Set X) :
    columnSet δ m hm A = ⋃ j : Fin m, A j ×ˢ ((quantize δ m hm) ⁻¹' {j}) := by
  ext z
  simp only [columnSet,mem_setOf_eq,mem_iUnion,mem_prod,mem_preimage,mem_singleton_iff]
  constructor
  · intro hz
    exact ⟨quantize δ m hm z.2,hz,rfl⟩
  · rintro ⟨j,hj,he⟩
    simpa only [he] using hj

theorem measurableSet_columnSet (m : ℕ) (hm : 0 < m) (A : Fin m → Set X)
    (hA : ∀ j, MeasurableSet (A j)) : MeasurableSet (columnSet δ m hm A) := by
  rw [columnSet_eq_union]
  exact MeasurableSet.iUnion (fun j => (hA j).prod ((measurable_quantize δ m hm) (measurableSet_singleton j)))

def columnAlgebra : Set (Set (X × AddCircle δ)) :=
  {s | ∃ (m : ℕ) (hm : 0 < m) (A : Fin m → Set X),
    (∀ j, MeasurableSet (A j)) ∧ s = columnSet δ m hm A}

theorem columnAlgebra_univ : Set.univ ∈ columnAlgebra (X := X) δ :=
  ⟨1,by decide,fun _ => Set.univ,fun _ => MeasurableSet.univ,rfl⟩

theorem columnAlgebra_measurable {s : Set (X × AddCircle δ)}
    (hs : s ∈ columnAlgebra δ) : MeasurableSet s := by
  obtain ⟨m,hm,A,hA,rfl⟩ := hs
  exact measurableSet_columnSet δ m hm A hA

/-- A product grid reads both original column indices exactly. -/
theorem columnAlgebra_isSetRing : IsSetRing (columnAlgebra (X := X) δ) where
  empty_mem := ⟨1,by decide,fun _ => ∅,fun _ => MeasurableSet.empty,rfl⟩
  union_mem := by
    rintro s t ⟨m,hm,A,hA,rfl⟩ ⟨n,hn,B,hB,rfl⟩
    refine ⟨m*n,Nat.mul_pos hm hn,
      fun j => A (coarseLeft m n hn j) ∪ B (coarseRight m n hm j),
      fun j => (hA _).union (hB _),?_⟩
    ext z
    simp only [columnSet,mem_union,mem_setOf_eq,coarseLeft_quantize δ m n hm hn,coarseRight_quantize δ m n hm hn]
  sdiff_mem := by
    rintro s t ⟨m,hm,A,hA,rfl⟩ ⟨n,hn,B,hB,rfl⟩
    refine ⟨m*n,Nat.mul_pos hm hn,
      fun j => A (coarseLeft m n hn j) \ B (coarseRight m n hm j),
      fun j => (hA _).diff (hB _),?_⟩
    ext z
    simp only [columnSet,mem_sdiff,mem_setOf_eq,coarseLeft_quantize δ m n hm hn,coarseRight_quantize δ m n hm hn]

/-- Every measurable base rectangle over a grid event is in the column algebra. -/
theorem rectangle_mem_columnAlgebra (A : Set X) (hA : MeasurableSet A)
    (m : ℕ) (hm : 0 < m) (S : Set (Fin m)) :
    A ×ˢ ((quantize δ m hm) ⁻¹' S) ∈ columnAlgebra δ := by
  classical
  refine ⟨m,hm,fun j => if j ∈ S then A else ∅,?_,?_⟩
  · intro j
    dsimp only
    split_ifs
    · exact hA
    · exact MeasurableSet.empty
  · ext z
    by_cases hz : quantize δ m hm z.2 ∈ S <;> simp [columnSet,hz]

/-- The measurable-column algebra generates the exact product measurable space. -/
theorem generateFrom_columnAlgebra :
    (inferInstance : MeasurableSpace (X × AddCircle δ)) = MeasurableSpace.generateFrom (columnAlgebra δ) := by
  have hdu : Set.univ ∈ gridGenerators δ := ⟨1,by decide,Set.univ,rfl⟩
  have hd : IsCountablySpanning (gridGenerators δ) :=
    ⟨fun _ : ℕ => Set.univ,fun _ => hdu,by ext z; exact ⟨fun _ => Set.mem_univ z,fun _ => Set.mem_iUnion.mpr ⟨0,Set.mem_univ z⟩⟩⟩
  have hg := generateFrom_eq_prod
    (MeasurableSpace.generateFrom_measurableSet (α := X)) (generateFrom_gridGenerators δ)
    isCountablySpanning_measurableSet hd
  apply le_antisymm
  · apply hg.symm.le.trans
    apply MeasurableSpace.generateFrom_mono
    rintro s ⟨A,hA,B,⟨m,hm,S,rfl⟩,rfl⟩
    exact rectangle_mem_columnAlgebra δ A hA m hm S
  · exact MeasurableSpace.generateFrom_le (fun s hs => columnAlgebra_measurable δ hs)

/-- Finitely many algebra sets admit one exact common grid with measurable columns. -/
theorem finite_column_family (q : ℕ) (S : Fin q → Set (X × AddCircle δ))
    (hS : ∀ j, S j ∈ columnAlgebra δ) :
    ∃ (m : ℕ) (hm : 0 < m) (A : Fin q → Fin m → Set X),
      (∀ j k, MeasurableSet (A j k)) ∧ ∀ j, S j = columnSet δ m hm (A j) := by
  induction q with
  | zero =>
    refine ⟨1,by decide,fun j => Fin.elim0 j,?_,?_⟩
    · intro j
      exact Fin.elim0 j
    · intro j
      exact Fin.elim0 j
  | succ q ih =>
    obtain ⟨m,hm,A,hA,hS0⟩ := hS 0
    obtain ⟨n,hn,B,hB,hStail⟩ := ih (fun j => S j.succ) (fun j => hS j.succ)
    let C : Fin (q+1) → Fin (m*n) → Set X := fun j => Fin.cases
      (fun k => A (coarseLeft m n hn k)) (fun j k => B j (coarseRight m n hm k)) j
    refine ⟨m*n,Nat.mul_pos hm hn,C,?_,?_⟩
    · intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · intro k
        exact hA _
      · intro l
        exact hB _ _
    · intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · rw [hS0]
        ext z
        simp only [C,Fin.cases_zero,columnSet,mem_setOf_eq,coarseLeft_quantize δ m n hm hn]
      · rw [hStail]
        ext z
        simp only [C,Fin.cases_succ,columnSet,mem_setOf_eq,coarseRight_quantize δ m n hm hn]

/-- A finite algebra-valued observable is a literal deterministic image of
one finite base observable paired with one actual circle grid. -/
theorem observable_factors_rectangle (q : ℕ) (ζ : X × AddCircle δ → Fin (q+1))
    (hζ : ∀ j, ζ ⁻¹' {j} ∈ columnAlgebra δ) :
    ∃ (m : ℕ) (hm : 0 < m) (ξ : X → (Fin (q+1) × Fin m → Bool))
      (hξ : Measurable ξ) (f : ((Fin (q+1) × Fin m → Bool) × Fin m) → Fin (q+1)),
      f ∘ rectangle δ ξ m hm = ζ := by
  classical
  obtain ⟨m,hm,A,hA,hsets⟩ := finite_column_family δ (q+1) (fun j => ζ ⁻¹' {j}) hζ
  let ξ : X → (Fin (q+1) × Fin m → Bool) := Metric.membershipPattern (fun jk => A jk.1 jk.2)
  have hξ : Measurable ξ := Metric.measurable_membershipPattern _ (fun jk => hA jk.1 jk.2)
  let f : ((Fin (q+1) × Fin m → Bool) × Fin m) → Fin (q+1) :=
    fun b => Metric.selectLabel q (fun j => b.1 (j,b.2))
  refine ⟨m,hm,ξ,hξ,f,?_⟩
  funext z
  apply Metric.selectLabel_unique
  intro j
  have hj := (Eq.to_iff (congrArg (fun s : Set (X × AddCircle δ) => z ∈ s) (hsets j))).symm
  change decide (z.1 ∈ A j (quantize δ m hm z.2)) = true ↔ j = ζ z
  rw [decide_eq_true_eq]
  change z.1 ∈ A j (quantize δ m hm z.2) ↔ ζ z = j at hj
  exact hj.trans eq_comm

end Foundations.Entropy.CircleGrid

