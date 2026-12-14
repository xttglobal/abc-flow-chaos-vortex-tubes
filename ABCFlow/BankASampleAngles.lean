/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongSampleBounds
import ABCFlow.BankAShortSampleBounds
import ABCFlow.BankAShortActualArguments
import ABCFlow.BankAShortManifoldPackaging

/-! Literal Euclidean acute angles of actual analytic manifold tangent planes.
The original binary64 sample is an exact rational real parameter.  Normal
vectors are nonzero and their kernels equal actual chart derivative ranges.
The signed-permutation transfer proves the same literal bounds on all 12 arcs. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankASampleAngles
open BankA BankAInvariantManifolds BankASaddleTimeMaps BankATransportedCones
open BankASymmetryTransfer BankALongGeometry BankALongCoordinates
open BankASampleCoordinates BankAAcuteAngleBounds
open BankAChartNormals BankAShortTransversality

def slopeNormal (p : ℝ) : Space := ![1,p,1]

theorem slopeNormal_ne_zero (p : ℝ) : slopeNormal p ≠ 0 := by
  intro h
  have hh := congrFun h 0
  norm_num [slopeNormal] at hh

theorem normalPlane_arctan (p : ℝ) :
    normalPlane (polarNormal (Real.arctan p)) = normalPlane (slopeNormal p) := by
  have he : polarNormal (Real.arctan p) = Real.cos (Real.arctan p) • slopeNormal p := by
    ext i
    fin_cases i <;> simp [polarNormal,slopeNormal,Real.sin_arctan,Real.cos_arctan] <;> ring
  rw [he,normalPlane_smul (Real.cos_arctan_pos p).ne']

/-- Actual analytic chart germs through the given physical point, and a literal
degree interval for the acute angle between their nonzero Euclidean normals. -/
def ChartsAt (C : Bool → ℝ → Plane → Space) (x : Space) (lo hi : ℝ) : Prop :=
  ∃ a c : ℝ, ∃ u v : Plane, ∃ n m : Space,
    ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
    AnalyticAt ℝ (C false a) u ∧ AnalyticAt ℝ (C true c) v ∧
    C false a u = x ∧ C true c v = x ∧
    LinearMap.range (fderiv ℝ (C false a) u).toLinearMap = normalPlane n ∧
    LinearMap.range (fderiv ℝ (C true c) v).toLinearMap = normalPlane m ∧
    n ≠ 0 ∧ m ≠ 0 ∧
    180*acuteAngle (WithLp.toLp 2 n) (WithLp.toLp 2 m)/Real.pi ∈ Icc lo hi

theorem ChartsAt.symmetry {C : Bool → ℝ → Plane → Space} {x : Space} {lo hi : ℝ}
    (h : ChartsAt C x lo hi) (j : Fin 12) :
    ChartsAt (fun α t u => lift j (C α t u)) (lift j x) lo hi := by
  obtain ⟨a,c,u,v,n,m,hu,hv,hua,hva,hup,hvp,hn,hm,hn0,hm0,ha⟩ := h
  refine ⟨a,c,u,v,linearWord (words j) n,linearWord (words j) m,hu,hv,
    (lift_analyticAt j _).comp hua,(lift_analyticAt j _).comp hva,
    congrArg (lift j) hup,congrArg (lift j) hvp,?_,?_,?_,?_,?_⟩
  · have hf := (lift_hasFDerivAt j _).comp u hua.differentiableAt.hasFDerivAt
    change LinearMap.range (fderiv ℝ (lift j ∘ C false a) u).toLinearMap = _
    rw [hf.fderiv]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
      (fderiv ℝ (C false a) u).toLinearMap) = _
    rw [LinearMap.range_comp,hn,map_normalPlane]
  · have hf := (lift_hasFDerivAt j _).comp v hva.differentiableAt.hasFDerivAt
    change LinearMap.range (fderiv ℝ (lift j ∘ C true c) v).toLinearMap = _
    rw [hf.fderiv]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
      (fderiv ℝ (C true c) v).toLinearMap) = _
    rw [LinearMap.range_comp,hm,map_normalPlane]
  · exact fun hz => hn0 ((LinearMap.injective_iff_surjective.mpr
      (linearWord_surjective (words j))) (hz.trans (map_zero _).symm))
  · exact fun hz => hm0 ((LinearMap.injective_iff_surjective.mpr
      (linearWord_surjective (words j))) (hz.trans (map_zero _).symm))
  · have he := acuteAngle_isometry (euclideanIsometry (words j))
      (WithLp.toLp 2 n) (WithLp.toLp 2 m)
    change acuteAngle (WithLp.toLp 2 (linearWord (words j) n))
      (WithLp.toLp 2 (linearWord (words j) m)) = _ at he
    rwa [he]

theorem long_sample_angles :
    ChartsAt translatedFlowedChart (arc longSample)
      (15267296437268329/1000000000000000) (3816824130867377/250000000000000) := by
  obtain ⟨a,u,χ,hu,hua,hup,hun,hχ,hχ0,hχ1⟩ := BankALongActualArguments.exists_beta
  obtain ⟨c,v,ψ,hv,hva,hvp,hvn,hψ,hψ0,hψ1⟩ := BankALongActualArguments.exists_alpha_reflected
  obtain ⟨p,hp,hpχ⟩ := BankALongSampleBounds.beta_slope hχ ⟨hχ0,hχ1⟩ long_beta_mem
  obtain ⟨q,hq,hqψ⟩ := BankALongSampleBounds.alpha_slope hψ ⟨hψ0,hψ1⟩ long_alpha_mem
  have hb : 0 < longBeta := lt_of_lt_of_le (by norm_num [longBetaBox]) long_beta_mem.1
  have ha : 0 < longAlpha := lt_of_lt_of_le (by norm_num [longAlphaBox]) long_alpha_mem.1
  have ht : trajectory 1 (clock longBeta) = arc longSample := by
    change arc (parameter 1 (clock longBeta)) = _
    rw [clock_parameter hb,long_beta_spatial]
  refine ⟨clock longBeta-a,clock longBeta-c,u,v,slopeNormal p,slopeNormal (-q),hu,hv,
    translatedFlowedChart_analyticAt false _ hua,translatedFlowedChart_analyticAt true _ hva,
    (hup _).trans ht,(hvp _).trans ht,?_,?_,slopeNormal_ne_zero p,
    slopeNormal_ne_zero (-q),?_⟩
  · rw [hun longBeta hb,hpχ,normalPlane_arctan]
  · have hh := hvn longAlpha ha
    rw [long_clocks_agree,hqψ,← Real.arctan_neg,normalPlane_arctan] at hh
    exact hh
  · have hh := BankALongLiteralAngle.literal_long_degrees hp hq
    change ((15267296437268329/1000000000000000 : ℚ) : ℝ) ≤ slopeDegrees p q ∧
      slopeDegrees p q ≤ ((3816824130867377/250000000000000 : ℚ) : ℝ) at hh
    norm_num only [Rat.cast_div,Rat.cast_ofNat] at hh
    exact hh

theorem all_long_sample_angles (j : Fin 12) :
    ChartsAt (BankALongCertifiedTransversality.symmetryChart j) (line j longSample)
      (15267296437268329/1000000000000000) (3816824130867377/250000000000000) := by
  change ChartsAt (fun α t u => lift j (translatedFlowedChart α t u)) (line j longSample) _ _
  rw [← lift_arc j longSample]
  exact long_sample_angles.symmetry j

theorem short_sample_angles :
    ChartsAt flowedChart (arc shortSample)
      (15538346158406199/200000000000000) (38845865396649849/500000000000000) := by
  obtain ⟨a,u,χ,hu,hua,hup,hun,hχ,hχ0,hχ1⟩ := BankAShortActualArguments.exists_beta
  obtain ⟨c,v,ψ,hv,hva,hvp,hvn,hψ,hψ0,hψ1⟩ := BankAShortActualArguments.exists_alpha_reflected
  obtain ⟨p,hp,hpχ⟩ := BankAShortSampleBounds.sample_slope hχ ⟨hχ0,hχ1⟩ short_beta_mem
  obtain ⟨q,hq,hqψ⟩ := BankAShortSampleBounds.sample_slope hψ ⟨hψ0,hψ1⟩ short_alpha_mem
  have hb : 0 < shortBeta := lt_of_lt_of_le (by norm_num [shortBox]) short_beta_mem.1
  have hb1 : shortBeta < 1 := lt_of_le_of_lt short_beta_mem.2 (by norm_num [shortBox])
  have ha : 0 < shortAlpha := lt_of_lt_of_le (by norm_num [shortBox]) short_alpha_mem.1
  have ha1 : shortAlpha < 1 := lt_of_le_of_lt short_alpha_mem.2 (by norm_num [shortBox])
  have ht : trajectory (-1) (BankAShortCoordinates.clock shortBeta) = arc shortSample := by
    change arc (parameter (-1) (BankAShortCoordinates.clock shortBeta)) = _
    rw [BankAShortCoordinates.clock_parameter hb hb1,BankAShortSampleBounds.short_beta_spatial]
  refine ⟨BankAShortCoordinates.clock shortBeta-a,BankAShortCoordinates.clock shortBeta-c,
    u,v,slopeNormal p,slopeNormal (-q),hu,hv,
    flowedChart_analyticAt false _ hua,flowedChart_analyticAt true _ hva,
    (hup _).trans ht,(hvp _).trans ht,?_,?_,slopeNormal_ne_zero p,
    slopeNormal_ne_zero (-q),?_⟩
  · rw [hun shortBeta hb hb1,hpχ,normalPlane_arctan]
  · have hh := hvn shortAlpha ha ha1
    rw [BankAShortSampleBounds.short_clocks_agree,hqψ,← Real.arctan_neg,normalPlane_arctan] at hh
    exact hh
  · have hh := BankAShortLiteralAngle.literal_short_degrees hp hq
    change ((15538346158406199/200000000000000 : ℚ) : ℝ) ≤ slopeDegrees p q ∧
      slopeDegrees p q ≤ ((38845865396649849/500000000000000 : ℚ) : ℝ) at hh
    norm_num only [Rat.cast_div,Rat.cast_ofNat] at hh
    exact hh

theorem all_short_sample_angles (j : Fin 12) :
    ChartsAt (transportedChart j) (line j shortSample)
      (15538346158406199/200000000000000) (38845865396649849/500000000000000) := by
  change ChartsAt (fun α t u => lift j (flowedChart α t u)) (line j shortSample) _ _
  rw [← lift_arc j shortSample]
  exact short_sample_angles.symmetry j

theorem ChartsAt.deck {C : Bool → ℝ → Plane → Space} {x : Space} {lo hi : ℝ}
    (h : ChartsAt C x lo hi) (k : Fin 3 → ℤ) :
    ChartsAt (fun α t u => C α t u+ABCFlow.deck k) (x+ABCFlow.deck k) lo hi := by
  obtain ⟨a,c,u,v,n,m,hu,hv,hua,hva,hup,hvp,hn,hm,hn0,hm0,ha⟩ := h
  refine ⟨a,c,u,v,n,m,hu,hv,hua.add analyticAt_const,hva.add analyticAt_const,
    congrArg (fun z => z+ABCFlow.deck k) hup,congrArg (fun z => z+ABCFlow.deck k) hvp,
    ?_,?_,hn0,hm0,ha⟩
  · have hd := hua.differentiableAt.hasFDerivAt.add_const (ABCFlow.deck k)
    change LinearMap.range (fderiv ℝ (fun u => C false a u+ABCFlow.deck k) u).toLinearMap = _
    rw [hd.fderiv]
    exact hn
  · have hd := hva.differentiableAt.hasFDerivAt.add_const (ABCFlow.deck k)
    change LinearMap.range (fderiv ℝ (fun v => C true c v+ABCFlow.deck k) v).toLinearMap = _
    rw [hd.fderiv]
    exact hm

/-- The manifold patches, point incidences, derivative kernels and angle are
attached to the very same witnesses. -/
def PatchedChartsAt (C : Bool → ℝ → Plane → Space)
    (P : Bool → ℝ → Plane → Prop) (x : Space) (lo hi : ℝ) : Prop :=
  ∃ a c : ℝ, ∃ u v : Plane, ∃ n m : Space,
    P false a u ∧ P true c v ∧ C false a u = x ∧ C true c v = x ∧
    LinearMap.range (fderiv ℝ (C false a) u).toLinearMap = normalPlane n ∧
    LinearMap.range (fderiv ℝ (C true c) v).toLinearMap = normalPlane m ∧
    n ≠ 0 ∧ m ≠ 0 ∧
    180*acuteAngle (WithLp.toLp 2 n) (WithLp.toLp 2 m)/Real.pi ∈ Icc lo hi

theorem ChartsAt.patch {C : Bool → ℝ → Plane → Space} {x : Space} {lo hi : ℝ}
    (h : ChartsAt C x lo hi) {P : Bool → ℝ → Plane → Prop}
    (hp : ∀ α t u, ‖u‖ < (data α).radius → AnalyticAt ℝ (C α t) u → P α t u) :
    PatchedChartsAt C P x lo hi := by
  obtain ⟨a,c,u,v,n,m,hu,hv,hua,hva,hup,hvp,hn,hm,hn0,hm0,ha⟩ := h
  exact ⟨a,c,u,v,n,m,hp false a u hu hua,hp true c v hv hva,hup,hvp,hn,hm,hn0,hm0,ha⟩

theorem all_long_sample_manifold_angles (j : Fin 12) (k : Fin 3 → ℤ) :
    PatchedChartsAt (BankALongManifoldPackaging.deckChart j k)
      (BankALongManifoldPackaging.ManifoldPatch j k) (line j longSample+ABCFlow.deck k)
      (15267296437268329/1000000000000000) (3816824130867377/250000000000000) := by
  have h : ChartsAt (BankALongManifoldPackaging.deckChart j k) (line j longSample+ABCFlow.deck k)
      (15267296437268329/1000000000000000) (3816824130867377/250000000000000) := by
    change ChartsAt (fun α t u => BankALongCertifiedTransversality.symmetryChart j α t u+
      ABCFlow.deck k) (line j longSample+ABCFlow.deck k) _ _
    exact (all_long_sample_angles j).deck k
  exact h.patch (fun α t u hu ha => BankALongManifoldPackaging.manifoldPatch j k α t hu ha)

theorem all_short_sample_manifold_angles (j : Fin 12) (k : Fin 3 → ℤ) :
    PatchedChartsAt (BankAShortManifoldPackaging.deckChart j k)
      (BankAShortManifoldPackaging.ManifoldPatch j k) (line j shortSample+ABCFlow.deck k)
      (15538346158406199/200000000000000) (38845865396649849/500000000000000) := by
  have h : ChartsAt (BankAShortManifoldPackaging.deckChart j k) (line j shortSample+ABCFlow.deck k)
      (15538346158406199/200000000000000) (38845865396649849/500000000000000) := by
    change ChartsAt (fun α t u => transportedChart j α t u+ABCFlow.deck k)
      (line j shortSample+ABCFlow.deck k) _ _
    exact (all_short_sample_angles j).deck k
  exact h.patch (fun α t u hu ha => BankAShortManifoldPackaging.manifoldPatch j k α t hu ha)

end ABCFlow.BankASampleAngles
