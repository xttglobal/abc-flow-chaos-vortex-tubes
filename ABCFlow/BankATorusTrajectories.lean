/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAAllTrajectories
import ABCFlow.TorusFlow

/-! The literal 24 arcs on the physical torus, including distinctness.
No invariant-manifold or transversality assertion is made here. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankA

def ends : Fin 12 → Fin 3 → ℤ :=
  ![![3,1,5], ![7,7,7], ![1,5,3], ![5,3,1], ![1,5,3], ![7,7,7],
    ![7,7,7], ![5,3,1], ![1,5,3], ![3,1,5], ![3,1,5], ![5,3,1]]
def endDeck : Fin 12 → Fin 3 → ℤ :=
  ![![0,0,0], ![0,0,-1], ![0,0,0], ![0,0,1], ![0,0,0], ![0,-1,0],
    ![-1,0,0], ![0,0,0], ![1,0,0], ![0,0,0], ![0,1,0], ![0,0,0]]
def latticePoint (b : Fin 3 → ℤ) : Space := fun i => Real.pi / 4 * (b i : ℝ)

theorem line_end_deck (j : Fin 12) :
    line j (Real.pi / 2) = latticePoint (ends j) + deck (endDeck j) := by
  fin_cases j <;> ext i <;> fin_cases i <;>
    simp [line, latticePoint, bases, directions, ends, endDeck, deck] <;> ring

theorem latticePoint_project_inj {b c : Fin 3 → ℤ}
    (hb : ∀ i, 0 ≤ b i ∧ b i < 8) (hc : ∀ i, 0 ≤ c i ∧ c i < 8)
    (h : project (latticePoint b) = project (latticePoint c)) : b = c := by
  ext i
  have mem (d : Fin 3 → ℤ) (hd : ∀ i, 0 ≤ d i ∧ d i < 8) :
      latticePoint d i ∈ Ico (0 : ℝ) (0 + 2 * Real.pi) := by
    have h0 : (0 : ℝ) ≤ d i := by exact_mod_cast (hd i).1
    have h8 : (d i : ℝ) < 8 := by exact_mod_cast (hd i).2
    dsimp [latticePoint]
    constructor <;> nlinarith [Real.pi_pos]
  have hi := (AddCircle.coe_eq_coe_iff_of_mem_Ico (mem b hb) (mem c hc)).mp
    (congrFun h i)
  have he : (b i : ℝ) = c i := by dsimp [latticePoint] at hi; nlinarith [Real.pi_pos]
  exact_mod_cast he

theorem endpoint_pair_injective : Function.Injective
    (fun j : Fin 12 => (project (line j 0), project (line j (Real.pi / 2)))) := by
  have hb : ∀ j i, 0 ≤ bases j i ∧ bases j i < 8 := by decide
  have he : ∀ j i, 0 ≤ ends j i ∧ ends j i < 8 := by decide
  have hf : Function.Injective (fun j : Fin 12 => (bases j, ends j)) := by decide
  intro j k h
  have h0 := congrArg Prod.fst h
  change project (line j 0) = project (line k 0) at h0
  have h1 := congrArg Prod.snd h
  simp only [line_end_deck, project_deck] at h1
  have hz (a : Fin 12) : line a 0 = latticePoint (bases a) := by
    ext i
    simp [line, latticePoint]
  rw [hz j, hz k] at h0
  have hbase : bases j = bases k :=
    latticePoint_project_inj (hb j) (hb k) h0
  exact hf (Prod.ext hbase (latticePoint_project_inj (he j) (he k) h1))

theorem projected_line_injOn (j : Fin 12) :
    InjOn (fun s => project (line j s)) (Ico 0 (2 * Real.pi)) := by
  have hd : ∃ i : Fin 3, directions j i = 1 ∨ directions j i = -1 := by
    fin_cases j <;> decide
  obtain ⟨i, hi⟩ := hd
  intro s hs t ht h
  obtain ⟨k, hk⟩ := (project_eq_iff _ _).mp h
  have hv := congrFun hk i
  change Real.pi / 4 * (bases j i : ℝ) + t * (directions j i : ℝ) =
    Real.pi / 4 * (bases j i : ℝ) + s * (directions j i : ℝ) +
      (k i : ℝ) * (2 * Real.pi) at hv
  rcases hi with hi | hi <;> rw [hi] at hv <;> norm_num at hv
  all_goals
    have hlo : (-1 : ℝ) < k i := by nlinarith [hs.1, hs.2, ht.1, ht.2, Real.pi_pos]
    have hhi : (k i : ℝ) < 1 := by nlinarith [hs.1, hs.2, ht.1, ht.2, Real.pi_pos]
    have hlo' : (-1 : ℤ) < k i := by exact_mod_cast hlo
    have hhi' : k i < (1 : ℤ) := by exact_mod_cast hhi
    have hk0 : k i = 0 := by omega
    simp only [hk0, Int.cast_zero, zero_mul, add_zero] at hv
    linarith

def arcSign (b : Bool) : ℝ := if b then 1 else -1
def orbit (j : Fin 12) (b : Bool) (t : ℝ) : Torus :=
  project (line j (parameter (arcSign b) t))

theorem orbit_flow (j : Fin 12) (b : Bool) (t : ℝ) :
    orbit j b t = torusFlow t (orbit j b 0) := by
  simp only [orbit, torusFlow_project, line_trajectory_eq_coverFlow j (arcSign b) t]

theorem orbit_add (j : Fin 12) (b : Bool) (s t : ℝ) :
    orbit j b (s + t) = torusFlow s (orbit j b t) := by
  rw [orbit_flow j b (s + t), orbit_flow j b t, torusFlow.map_add]

theorem orbit_limits (j : Fin 12) (b : Bool) :
    Tendsto (orbit j b) atBot (𝓝 (project (line j 0))) ∧
    Tendsto (orbit j b) atTop (𝓝 (project (line j (Real.pi / 2)))) := by
  cases b
  · exact ⟨project_continuous.continuousAt.tendsto.comp (all_short_complete_heteroclinic j).2.2.1,
      project_continuous.continuousAt.tendsto.comp (all_short_complete_heteroclinic j).2.2.2⟩
  · have h := project_continuous.continuousAt.tendsto.comp
      (all_long_complete_heteroclinic j).2.2.1
    rw [line_long_start_deck, project_deck] at h
    exact ⟨h, project_continuous.continuousAt.tendsto.comp
      (all_long_complete_heteroclinic j).2.2.2⟩

theorem parameter_period_mem (b : Bool) (t : ℝ) :
    parameter (arcSign b) t ∈ Ico 0 (2 * Real.pi) := by
  cases b
  · have h := short_parameter_mem t
    change 0 ≤ parameter (-1) t ∧ parameter (-1) t < 2 * Real.pi
    constructor <;> linarith [h.1, h.2, Real.pi_pos]
  · have h := long_parameter_mem t
    change 0 ≤ parameter 1 t ∧ parameter 1 t < 2 * Real.pi
    constructor <;> linarith [h.1, h.2, Real.pi_pos]

theorem orbit_injective (j : Fin 12) (b : Bool) : Function.Injective (orbit j b) := by
  intro s t h
  have hp := projected_line_injOn j (parameter_period_mem b s) (parameter_period_mem b t) h
  exact parameter_injective (by cases b <;> norm_num [arcSign]) hp

theorem orbit_intersection_index {j k : Fin 12} {b c : Bool} {s t : ℝ}
    (h : orbit j b s = orbit k c t) : j = k := by
  have heq : (fun u => orbit j b (u + s)) = (fun u => orbit k c (u + t)) := by
    funext u
    rw [orbit_add, orbit_add, h]
  have hm := (orbit_limits j b).1.comp (tendsto_atBot_add_const_right atBot s tendsto_id)
  have hn := (orbit_limits k c).1.comp (tendsto_atBot_add_const_right atBot t tendsto_id)
  have hp := (orbit_limits j b).2.comp (tendsto_atTop_add_const_right atTop s tendsto_id)
  have hq := (orbit_limits k c).2.comp (tendsto_atTop_add_const_right atTop t tendsto_id)
  change Tendsto (fun u => orbit j b (u + s)) _ _ at hm hp
  rw [heq] at hm hp
  exact endpoint_pair_injective (Prod.ext (tendsto_nhds_unique hm hn) (tendsto_nhds_unique hp hq))

theorem orbit_intersection_class {j k : Fin 12} {b c : Bool} {s t : ℝ}
    (h : orbit j b s = orbit k c t) : j = k ∧ b = c := by
  have hj := orbit_intersection_index h
  subst k
  refine ⟨rfl, ?_⟩
  have hp := projected_line_injOn j (parameter_period_mem b s) (parameter_period_mem c t) h
  cases b <;> cases c
  · rfl
  · have h1 := short_parameter_mem s
    have h2 := long_parameter_mem t
    change parameter (-1) s = parameter 1 t at hp
    linarith [h1.2, h2.1]
  · have h1 := long_parameter_mem s
    have h2 := short_parameter_mem t
    change parameter 1 s = parameter (-1) t at hp
    linarith [h1.1, h2.2]
  · rfl

theorem all_twenty_four_distinct : Function.Injective
    (fun p : Fin 12 × Bool => range (orbit p.1 p.2)) := by
  intro p q h
  change range (orbit p.1 p.2) = range (orbit q.1 q.2) at h
  have hm : orbit p.1 p.2 0 ∈ range (orbit q.1 q.2) := by rw [← h]; exact mem_range_self 0
  obtain ⟨t, ht⟩ := hm
  obtain ⟨hj, hb⟩ := orbit_intersection_class ht.symm
  exact Prod.ext hj hb

theorem distinct_orbits_disjoint {p q : Fin 12 × Bool} (h : p ≠ q) :
    Disjoint (range (orbit p.1 p.2)) (range (orbit q.1 q.2)) := by
  rw [Set.disjoint_left]
  rintro x ⟨s, rfl⟩ ⟨t, ht⟩
  obtain ⟨hj, hb⟩ := orbit_intersection_class ht.symm
  exact h (Prod.ext hj hb)

end ABCFlow.BankA
