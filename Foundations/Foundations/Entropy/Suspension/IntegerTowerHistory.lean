/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.IntegerTowerCode
import Foundations.Entropy.Suspension.IntegerTowerPreservation
import Foundations.Entropy.Metric.ConditionalRate

/-! Exact finite-history reconstruction for the literal integer-roof tower.
No independence of a variable return depth is assumed. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.IntegerRoofTower
variable {X J : Type*} [MeasurableSpace X]

/-- Equal base pasts of length d render the same tower symbol at time -d.
The roof is part of the base symbol through the explicit decoder rho. -/
theorem base_past_determines_symbol (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (γ : X → J) (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x)
    (d : ℕ) (hd : 0 < d) (x y : X)
    (he : ∀ e : ℕ, 0 < e → e ≤ d → γ ((R.symm^[e]) x) = γ ((R.symm^[e]) y)) :
    code r γ ((prev R r hpos)^[d] (base r hpos x)) =
      code r γ ((prev R r hpos)^[d] (base r hpos y)) := by
  induction d using Nat.strong_induction_on generalizing x y with
  | h d ih =>
    have hfirst : γ (R.symm x) = γ (R.symm y) := by
      simpa only [Function.iterate_one] using he 1 Nat.zero_lt_one hd
    have hheight : r (R.symm x) = r (R.symm y) := by
      rw [← hroof,← hroof,hfirst]
    by_cases hle : d ≤ r (R.symm x)
    · rw [prev_iterate_base R r hpos x d hd hle,
        prev_iterate_base R r hpos y d hd (hheight ▸ hle)]
      simp only [code]
      by_cases hzero : r (R.symm x)-d = 0
      · simp [← hheight,hzero,hfirst]
      · simp [← hheight,hzero]
    · have hp := hpos (R.symm x)
      have hd' : 0 < d-r (R.symm x) := by omega
      have hs : d = (d-r (R.symm x)) + r (R.symm x) := by omega
      have hx : (prev R r hpos)^[d] (base r hpos x) =
          (prev R r hpos)^[d-r (R.symm x)] (base r hpos (R.symm x)) := by
        conv_lhs => rw [hs,Function.iterate_add_apply,prev_base_return]
      have hy : (prev R r hpos)^[d] (base r hpos y) =
          (prev R r hpos)^[d-r (R.symm x)] (base r hpos (R.symm y)) := by
        conv_lhs => rw [hs,Function.iterate_add_apply,hheight,prev_base_return]
        rw [hheight]
      rw [hx,hy]
      apply ih (d-r (R.symm x)) (by omega) hd' (R.symm x) (R.symm y)
      intro e he0 hed
      have hh := he (e+1) (by omega) (by omega)
      simpa only [Function.iterate_succ_apply] using hh

/-- Base past words, excluding the present. -/
def basePastName (R : X ≃ᵐ X) (γ : X → J) (L : ℕ) : X → (Fin L → J) :=
  Metric.name R.symm γ L ∘ R.symm

theorem basePastName_apply (R : X ≃ᵐ X) (γ : X → J) (L : ℕ) (x : X) (i : Fin L) :
    basePastName R γ L x i = γ ((R.symm^[i.val+1]) x) := by
  simp only [basePastName,Function.comp_apply,Metric.name,Function.iterate_succ_apply]

/-- Equal base words render identical length-L tower past words at level zero. -/
theorem base_past_determines_tower_past (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (γ : X → J) (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x)
    (L : ℕ) (x y : X) (he : basePastName R γ L x = basePastName R γ L y) :
    pastName R r hpos γ L (base r hpos x) = pastName R r hpos γ L (base r hpos y) := by
  funext i
  rw [pastName_apply,pastName_apply]
  apply base_past_determines_symbol R r hpos γ ρ hroof (i.val+1) (by omega) x y
  intro e he0 hei
  have heL : e-1 < L := by have := i.isLt; omega
  have hh := congrFun he ⟨e-1,heL⟩
  simpa only [basePastName_apply,show e-1+1 = e by omega] using hh

/-- Any two base points with equal first K tower-past symbols have the same
preceding base symbol and preceding roof height. -/
theorem tower_past_first_symbol (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (x y : X)
    (he : ∀ d : ℕ, 0 < d → d ≤ K →
      code r γ ((prev R r hpos)^[d] (base r hpos x)) =
        code r γ ((prev R r hpos)^[d] (base r hpos y))) :
    γ (R.symm x) = γ (R.symm y) ∧ r (R.symm x) = r (R.symm y) := by
  have hx := hpos (R.symm x)
  have hy := hpos (R.symm y)
  have hheight : r (R.symm x) = r (R.symm y) := by
    rcases lt_trichotomy (r (R.symm x)) (r (R.symm y)) with h | h | h
    · have hh := he (r (R.symm x)) hx (hK _)
      rw [prev_base_return,code_base,prev_iterate_base R r hpos y _ hx h.le] at hh
      have hz : r (R.symm y)-r (R.symm x) ≠ 0 := by omega
      simp [code,hz] at hh
    · exact h
    · have hh := he (r (R.symm y)) hy (hK _)
      rw [prev_iterate_base R r hpos x _ hy h.le,prev_base_return,code_base] at hh
      have hz : r (R.symm x)-r (R.symm y) ≠ 0 := by omega
      simp [code,hz] at hh
  refine ⟨?_,hheight⟩
  have hh := he (r (R.symm x)) hx (hK _)
  rw [prev_base_return,code_base,hheight,prev_base_return,code_base] at hh
  exact Option.some.inj hh

/-- K*n tower past steps contain the previous n base symbols. Each recursive
peeling removes the first actual roof, which is between one and K. -/
theorem tower_past_determines_base_symbols (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J)
    (n : ℕ) (x y : X)
    (he : ∀ d : ℕ, 0 < d → d ≤ K*n →
      code r γ ((prev R r hpos)^[d] (base r hpos x)) =
        code r γ ((prev R r hpos)^[d] (base r hpos y))) :
    ∀ e : ℕ, 0 < e → e ≤ n → γ ((R.symm^[e]) x) = γ ((R.symm^[e]) y) := by
  induction n generalizing x y with
  | zero => intro e he0 hen; omega
  | succ n ih =>
    have hsmall : ∀ d : ℕ, 0 < d → d ≤ K →
        code r γ ((prev R r hpos)^[d] (base r hpos x)) =
          code r γ ((prev R r hpos)^[d] (base r hpos y)) := by
      intro d hd0 hdK
      exact he d hd0 (by rw [Nat.mul_succ]; omega)
    obtain ⟨hfirst,hheight⟩ := tower_past_first_symbol R r hpos K hK γ x y hsmall
    have htail : ∀ d : ℕ, 0 < d → d ≤ K*n →
        code r γ ((prev R r hpos)^[d] (base r hpos (R.symm x))) =
          code r γ ((prev R r hpos)^[d] (base r hpos (R.symm y))) := by
      intro d hd0 hdn
      have hh := he (d+r (R.symm x)) (by omega) (by
        rw [Nat.mul_succ]
        have := hK (R.symm x)
        omega)
      rw [Function.iterate_add_apply,prev_base_return] at hh
      conv_rhs at hh => rw [hheight,Function.iterate_add_apply,prev_base_return]
      exact hh
    intro e he0 hen
    by_cases he1 : e = 1
    · simpa only [he1,Function.iterate_one] using hfirst
    · have hh := ih (R.symm x) (R.symm y) htail (e-1) (by omega) (by omega)
      simpa only [← Function.iterate_succ_apply,Nat.succ_eq_add_one,show e-1+1 = e by omega] using hh

/-- Equal tower words of length K*n recover identical base words of length n. -/
theorem tower_past_determines_base_past (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J)
    (n : ℕ) (x y : X)
    (he : pastName R r hpos γ (K*n) (base r hpos x) =
      pastName R r hpos γ (K*n) (base r hpos y)) :
    basePastName R γ n x = basePastName R γ n y := by
  have hall := tower_past_determines_base_symbols R r hpos K hK γ n x y (by
    intro d hd0 hdn
    have hi : d-1 < K*n := by omega
    have hh := congrFun he ⟨d-1,hi⟩
    simpa only [pastName_apply,show d-1+1 = d by omega] using hh)
  funext i
  rw [basePastName_apply,basePastName_apply]
  exact hall (i.val+1) (by omega) i.isLt

/-- A total finite renderer exists; it is exact on every actual base word. -/
theorem exists_base_to_tower_decoder (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (γ : X → J) (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x)
    (L : ℕ) :
    ∃ a : (Fin L → J) → (Fin L → Option J),
      a ∘ basePastName R γ L = pastName R r hpos γ L ∘ base r hpos := by
  classical
  let a : (Fin L → J) → (Fin L → Option J) := fun v =>
    if h : ∃ x, basePastName R γ L x = v then
      pastName R r hpos γ L (base r hpos h.choose) else fun _ => none
  refine ⟨a,?_⟩
  funext x
  have hx : ∃ y, basePastName R γ L y = basePastName R γ L x := ⟨x,rfl⟩
  simp only [Function.comp_apply,a,dif_pos hx]
  exact base_past_determines_tower_past R r hpos γ ρ hroof L hx.choose x hx.choose_spec

/-- A total decoder recovers the previous n base symbols from K*n tower
symbols, without any independence or random-depth hypothesis. -/
theorem exists_tower_to_base_decoder [Nonempty J] (R : X ≃ᵐ X) (r : X → ℕ)
    (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (n : ℕ) :
    ∃ b : (Fin (K*n) → Option J) → (Fin n → J),
      b ∘ (pastName R r hpos γ (K*n) ∘ base r hpos) = basePastName R γ n := by
  classical
  let b : (Fin (K*n) → Option J) → (Fin n → J) := fun v =>
    if h : ∃ x, pastName R r hpos γ (K*n) (base r hpos x) = v then
      basePastName R γ n h.choose else fun _ => Classical.choice inferInstance
  refine ⟨b,?_⟩
  funext x
  have hx : ∃ y, pastName R r hpos γ (K*n) (base r hpos y) =
      pastName R r hpos γ (K*n) (base r hpos x) := ⟨x,rfl⟩
  simp only [Function.comp_apply,b,dif_pos hx]
  exact tower_past_determines_base_past R r hpos K hK γ n hx.choose x hx.choose_spec

variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
    [MeasurableSpace (Option J)] [DiscreteMeasurableSpace (Option J)]

omit [MeasurableSpace (Option J)] [DiscreteMeasurableSpace (Option J)] in
theorem measurable_basePastName (R : X ≃ᵐ X) (γ : X → J) (hγ : Measurable γ) (L : ℕ) :
    Measurable (basePastName R γ L) :=
  (Metric.measurable_name R.symm R.symm.measurable γ hγ L).comp R.symm.measurable

/-- Literal decoder maps bound the pulled-back tower conditional entropy
between the two deterministic base-history depths Kn and n. -/
theorem base_conditional_bounds (μ : Measure X) [IsProbabilityMeasure μ]
    (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (hγ : Measurable γ)
    (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x) (n : ℕ) :
    Metric.conditionalNameEntropy R.symm μ γ R.symm.measurable hγ (K*n) ≤
      Metric.conditionalPartitionEntropy μ γ (pastName R r hpos γ (K*n) ∘ base r hpos)
        hγ ((measurable_pastName R r hr hpos γ hγ (K*n)).comp (measurable_base r hpos)) ∧
    Metric.conditionalPartitionEntropy μ γ (pastName R r hpos γ (K*n) ∘ base r hpos)
        hγ ((measurable_pastName R r hr hpos γ hγ (K*n)).comp (measurable_base r hpos)) ≤
      Metric.conditionalNameEntropy R.symm μ γ R.symm.measurable hγ n := by
  letI : Nonempty J := ⟨γ (Classical.choice (nonempty_of_isProbabilityMeasure μ))⟩
  obtain ⟨a,ha⟩ := exists_base_to_tower_decoder R r hpos γ ρ hroof (K*n)
  obtain ⟨b,hb⟩ := exists_tower_to_base_decoder R r hpos K hK γ n
  have hlo := Metric.conditionalPartitionEntropy_map_conditioning_le μ γ (basePastName R γ (K*n))
    hγ (measurable_basePastName R γ hγ (K*n)) a
  simp only [ha] at hlo
  have hhi := Metric.conditionalPartitionEntropy_map_conditioning_le μ γ
    (pastName R r hpos γ (K*n) ∘ base r hpos) hγ
    ((measurable_pastName R r hr hpos γ hγ (K*n)).comp (measurable_base r hpos)) b
  simp only [hb] at hhi
  exact ⟨hlo,hhi⟩

/-- The actual tower finite-past entropy obeys the deterministic squeeze. -/
theorem conditional_tower_bounds (μ : Measure X) [IsProbabilityMeasure μ]
    (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (hγ : Measurable γ)
    (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x) (n : ℕ) (hn : 0 < n) :
    letI := probability_isProbability μ r hr hpos K hK
    let c := 1 / (∫ x, (r x : ℝ) ∂μ)
    c * Metric.conditionalNameEntropy R.symm μ γ R.symm.measurable hγ (K*n) ≤
      Metric.conditionalNameEntropy (equiv R r hr hpos).symm (probability μ r) (code r γ)
        (equiv R r hr hpos).symm.measurable (measurable_code r γ hγ) (K*n) ∧
    Metric.conditionalNameEntropy (equiv R r hr hpos).symm (probability μ r) (code r γ)
        (equiv R r hr hpos).symm.measurable (measurable_code r γ hγ) (K*n) ≤
      c * Metric.conditionalNameEntropy R.symm μ γ R.symm.measurable hγ n := by
  letI := probability_isProbability μ r hr hpos K hK
  have hL : K ≤ K*n := Nat.le_mul_of_pos_right K hn
  have he := conditional_code_past μ R r hr hpos K hK γ hγ ρ hroof (K*n) hL
  change Metric.conditionalNameEntropy (equiv R r hr hpos).symm (probability μ r) (code r γ)
    (equiv R r hr hpos).symm.measurable (measurable_code r γ hγ) (K*n) = _ at he
  dsimp only
  rw [he]
  have hc : 0 ≤ 1 / (∫ x, (r x : ℝ) ∂μ) :=
    one_div_nonneg.mpr (zero_le_one.trans (roof_mean_bounds μ r hr hpos K hK).1)
  have h := base_conditional_bounds μ R r hr hpos K hK γ hγ ρ hroof n
  exact ⟨mul_le_mul_of_nonneg_left h.1 hc,mul_le_mul_of_nonneg_left h.2 hc⟩

open Filter
open scoped Topology
/-- Exact entropy rate of the actual marked tower code. No ergodicity,
independence, supplied history decoder, or entropy witness is assumed. -/
theorem partitionEntropyRate_code (μ : Measure X) [IsProbabilityMeasure μ]
    (R : X ≃ᵐ X) (hR : MeasurePreserving R μ μ) (r : X → ℕ)
    (hr : Measurable r) (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K)
    (γ : X → J) (hγ : Measurable γ) (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x) :
    letI := probability_isProbability μ r hr hpos K hK
    Metric.partitionEntropyRate (equiv R r hr hpos) (probability μ r) (code r γ)
      (equiv R r hr hpos).measurable (measurable_code r γ hγ) =
      (1 / (∫ x, (r x : ℝ) ∂μ)) * Metric.partitionEntropyRate R μ γ R.measurable hγ := by
  letI := probability_isProbability μ r hr hpos K hK
  have hk : 0 < K := lt_of_lt_of_le (hpos (Classical.choice (nonempty_of_isProbabilityMeasure μ))) (hK _)
  have hindex : Tendsto (fun n : ℕ => K*n) atTop atTop :=
    tendsto_atTop_mono (fun n => Nat.le_mul_of_pos_left n hk) tendsto_id
  have ht := (Metric.tendsto_past_conditionalNameEntropy (equiv R r hr hpos) (probability μ r)
    (probability_preserving μ R hR r hr hpos) (code r γ) (measurable_code r γ hγ)).comp hindex
  have hb := Metric.tendsto_past_conditionalNameEntropy R μ hR γ hγ
  have hc : Tendsto (fun _ : ℕ => (1 / (∫ x, (r x : ℝ) ∂μ))) atTop
      (𝓝 (1 / (∫ x, (r x : ℝ) ∂μ))) := tendsto_const_nhds
  have hlo := hc.mul (hb.comp hindex)
  have hhi := hc.mul hb
  apply le_antisymm
  · apply le_of_tendsto_of_tendsto ht hhi
    filter_upwards [eventually_ge_atTop 1] with n hn
    exact (conditional_tower_bounds μ R r hr hpos K hK γ hγ ρ hroof n hn).2
  · apply le_of_tendsto_of_tendsto hlo ht
    filter_upwards [eventually_ge_atTop 1] with n hn
    exact (conditional_tower_bounds μ R r hr hpos K hK γ hγ ρ hroof n hn).1

end Foundations.Entropy.IntegerRoofTower


