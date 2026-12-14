/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreSectionModel
import ABCFlow.KAMLocalFirstReturn

/-! Both certified cores have genuine local-disc first-return neighborhoods
for their identical stored return maps, times and section-model witnesses. -/
set_option autoImplicit false
noncomputable section
open Set

namespace ABCFlow.KAM

theorem core_i_disc_return_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m)=chart .i m+scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧
        RadialIntersectionModelData N ∧ SectionModelData N ∧
        Nonempty (LocalDiscReturnNeighborhood N) := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec⟩ :=
    core_i_section_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec,
    localDiscReturnNeighborhood_exists N (recordedFixedBox_subset_fluxBox .i hm) hp⟩

theorem core_ii_disc_return_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧
        RadialIntersectionModelData N ∧ SectionModelData N ∧
        Nonempty (LocalDiscReturnNeighborhood N) := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec⟩ :=
    core_ii_section_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec,
    localDiscReturnNeighborhood_exists N (recordedFixedBox_subset_fluxBox .ii hm) hp⟩

end ABCFlow.KAM

