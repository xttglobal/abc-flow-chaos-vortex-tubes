/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASampleAngles

/-! The uniform short-arc bound is the acute dihedral angle of the same
actual embedded manifold patches, at every literal spatial parameter and
every integer lift. The physical clock is eliminated using its full range. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAUniformManifoldAngles
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAChartNormals
open BankASymmetryTransfer BankATransportedCones BankAAllShortTransversality
open BankAAcuteAngleBounds

theorem sin_acuteAngle {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (n m : V) : Real.sin (acuteAngle n m) = Real.sin (InnerProductGeometry.angle n m) := by
  rw [acuteAngle_eq_min]
  rcases le_total (InnerProductGeometry.angle n m)
      (Real.pi-InnerProductGeometry.angle n m) with h | h
  · rw [min_eq_left h]
  · rw [min_eq_right h,Real.sin_pi_sub]

theorem polarNormal_ne_zero (p : ℝ) : polarNormal p ≠ 0 := by
  intro h
  have hc := congrFun h 0
  have hs := congrFun h 1
  simp only [polarNormal,Matrix.cons_val_zero,Matrix.cons_val_one,Pi.zero_apply] at hc hs
  have hi := Real.sin_sq_add_cos_sq p
  rw [hs,hc] at hi
  norm_num at hi

theorem transportedNormal_ne_zero (j : Fin 12) (p : ℝ) : transportedNormal j p ≠ 0 := by
  intro h
  apply polarNormal_ne_zero p
  exact (LinearMap.injective_iff_surjective.mpr (linearWord_surjective (words j)))
    (h.trans (map_zero _).symm)

/-- Nonzero normals, literal Euclidean acute angle and actual basin patches
all refer to one pair of chart witnesses through the specified cover point. -/
theorem all_short_uniform_manifold_angles (j : Fin 12) (k : Fin 3 → ℤ)
    {s : ℝ} (hs : s ∈ Ioo 0 (Real.pi/2)) :
    ∃ a c : ℝ, ∃ u v : Plane, ∃ n m : Space,
      BankAShortManifoldPackaging.ManifoldPatch j k false a u ∧
      BankAShortManifoldPackaging.ManifoldPatch j k true c v ∧
      BankAShortManifoldPackaging.deckChart j k false a u = line j s+deck k ∧
      BankAShortManifoldPackaging.deckChart j k true c v = line j s+deck k ∧
      LinearMap.range (fderiv ℝ (BankAShortManifoldPackaging.deckChart j k false a) u).toLinearMap = normalPlane n ∧
      LinearMap.range (fderiv ℝ (BankAShortManifoldPackaging.deckChart j k true c) v).toLinearMap = normalPlane m ∧
      n ≠ 0 ∧ m ≠ 0 ∧
      Real.sqrt 2/4 ≤ Real.sin (acuteAngle (WithLp.toLp 2 n) (WithLp.toLp 2 m)) := by
  obtain ⟨b,hb⟩ := (show s ∈ range (parameter (-1)) by rwa [short_parameter_range])
  obtain ⟨a,c,u,v,p,q,hu,hv,hua,hva,hup,hvp,hn,hm,hang⟩ := all_short_actual_angle_charts j b
  have hau : AnalyticAt ℝ (BankAShortManifoldPackaging.deckChart j k false (b-a)) u :=
    hua.add analyticAt_const
  have hav : AnalyticAt ℝ (BankAShortManifoldPackaging.deckChart j k true (b-c)) v :=
    hva.add analyticAt_const
  refine ⟨b-a,b-c,u,v,transportedNormal j p,transportedNormal j q,
    BankAShortManifoldPackaging.manifoldPatch j k false (b-a) hu hau,
    BankAShortManifoldPackaging.manifoldPatch j k true (b-c) hv hav,?_,?_,?_,?_,
    transportedNormal_ne_zero j p,transportedNormal_ne_zero j q,?_⟩
  · exact (congrArg (fun x => x+deck k) hup).trans (congrArg (fun z => line j z+deck k) hb)
  · exact (congrArg (fun x => x+deck k) hvp).trans (congrArg (fun z => line j z+deck k) hb)
  · have hd := hua.differentiableAt.hasFDerivAt.add_const (deck k)
    rw [show fderiv ℝ (BankAShortManifoldPackaging.deckChart j k false (b-a)) u = _ from hd.fderiv]
    exact hn
  · have hd := hva.differentiableAt.hasFDerivAt.add_const (deck k)
    rw [show fderiv ℝ (BankAShortManifoldPackaging.deckChart j k true (b-c)) v = _ from hd.fderiv]
    exact hm
  · rwa [sin_acuteAngle]

theorem all_short_spatial_transversality (j : Fin 12) (k : Fin 3 → ℤ)
    {s : ℝ} (hs : s ∈ Ioo 0 (Real.pi/2)) :
    ∃ a c : ℝ, ∃ u v : Plane,
      BankAShortManifoldPackaging.ManifoldPatch j k false a u ∧
      BankAShortManifoldPackaging.ManifoldPatch j k true c v ∧
      BankAShortManifoldPackaging.deckChart j k false a u = line j s+deck k ∧
      BankAShortManifoldPackaging.deckChart j k true c v = line j s+deck k ∧
      LinearMap.range (fderiv ℝ (BankAShortManifoldPackaging.deckChart j k false a) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (BankAShortManifoldPackaging.deckChart j k true c) v).toLinearMap = ⊤ := by
  obtain ⟨b,hb⟩ := (show s ∈ range (parameter (-1)) by rwa [short_parameter_range])
  obtain ⟨a,c,u,v,_,_,hu,hv,hup,hvp,htrans⟩ :=
    BankAShortManifoldPackaging.all_short_manifold_transversality j k b
  rw [hb] at hup hvp
  exact ⟨b-a,b-c,u,v,hu,hv,hup,hvp,htrans⟩

theorem all_long_spatial_transversality (j : Fin 12) (k : Fin 3 → ℤ)
    {s : ℝ} (hs : s ∈ Ioo (Real.pi/2) (2*Real.pi)) :
    ∃ a c : ℝ, ∃ u v : Plane,
      BankALongManifoldPackaging.ManifoldPatch j k false a u ∧
      BankALongManifoldPackaging.ManifoldPatch j k true c v ∧
      BankALongManifoldPackaging.deckChart j k false a u = line j s+deck k ∧
      BankALongManifoldPackaging.deckChart j k true c v = line j s+deck k ∧
      LinearMap.range (fderiv ℝ (BankALongManifoldPackaging.deckChart j k false a) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (BankALongManifoldPackaging.deckChart j k true c) v).toLinearMap = ⊤ := by
  obtain ⟨b,hb⟩ := (show s ∈ range (parameter 1) by rwa [long_parameter_range])
  obtain ⟨a,c,u,v,hu,hv,hup,hvp,htrans⟩ :=
    BankALongManifoldPackaging.all_long_manifold_transversality j k b
  rw [hb] at hup hvp
  exact ⟨b-a,b-c,u,v,hu,hv,hup,hvp,htrans⟩

end ABCFlow.BankAUniformManifoldAngles
