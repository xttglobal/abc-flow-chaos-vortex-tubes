/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Faces
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIC0
open Set KAM PlanarLoop Family

theorem core_ii_exists :
    ∃ m ∈ recordedFixedBox .ii, ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0 < T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) := by
  apply core_ii_exists_of_unique_events ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
    (1238586462630/100000000000) (1238586462637/100000000000) (by norm_num) crossing
  · intro v hv t ht he
    have h := period_mem v hv t ht he
    change ((1238586462630/100000000000 : ℚ) : ℝ) ≤ t ∧
      t ≤ ((1238586462637/100000000000 : ℚ) : ℝ) at h
    norm_num at h ⊢
    exact h
  · intro i v hv hf t ht he
    fin_cases i
    · exact row0_lower v hv hf t ht he
    · exact row1_lower v hv hf t ht he
  · intro i v hv hf t ht he
    fin_cases i
    · exact row0_upper v hv hf t ht he
    · exact row1_upper v hv hf t ht he

theorem core_ii_analytic_area_return_exists :
    ∃ m ∈ recordedFixedBox .ii, ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0 < T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      Nonempty (AnalyticAreaReturnNeighborhood .ii m T) := by
  obtain ⟨m,hm,T,hT,hp,hclose⟩ := core_ii_exists
  exact ⟨m,hm,T,hT,hp,hclose,
    exists_analytic_area_return_neighborhood .ii m T (recordedFixedBox_subset_fluxBox .ii hm) hp hclose⟩

end ABCFlow.KAMCoreIIC0
