/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitCornerScalar0
import ABCFlow.ExitAdjacentScalar0
import ABCFlow.ExitAdjacentScalar1
import ABCFlow.ExitAdjacentScalar2
import ABCFlow.ExitAdjacentScalar3
import ABCFlow.ExitAdjacentScalar4
import ABCFlow.ExitAdjacentScalar5
import ABCFlow.ExitAdjacentScalar6
import ABCFlow.ExitAdjacentScalar7
import ABCFlow.ExitAdjacentScalar8
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ExitCornerScalar0
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-1 : ℚ) / 1) : ℝ) (((-31 : ℚ) / 32) : ℝ)) :
    Carries ExitCornerReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-15 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-15 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-15 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-15 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitCornerReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitCornerReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitCornerReduced.state0.parameters) = ExitCornerReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.corner_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-1 : ℚ) / 1) : ℝ) (((-31 : ℚ) / 32) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitCornerReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitCornerScalar0
namespace ABCFlow.ExitAdjacentScalar0
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-31 : ℚ) / 32) : ℝ) (((-15 : ℚ) / 16) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-31 : ℚ) / 32) : ℝ) (((-15 : ℚ) / 16) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar0
namespace ABCFlow.ExitAdjacentScalar1
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-15 : ℚ) / 16) : ℝ) (((-29 : ℚ) / 32) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-15 : ℚ) / 16) : ℝ) (((-29 : ℚ) / 32) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar1
namespace ABCFlow.ExitAdjacentScalar2
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-29 : ℚ) / 32) : ℝ) (((-7 : ℚ) / 8) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-29 : ℚ) / 32) : ℝ) (((-7 : ℚ) / 8) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar2
namespace ABCFlow.ExitAdjacentScalar3
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-7 : ℚ) / 8) : ℝ) (((-27 : ℚ) / 32) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-7 : ℚ) / 8) : ℝ) (((-27 : ℚ) / 32) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar3
namespace ABCFlow.ExitAdjacentScalar4
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-27 : ℚ) / 32) : ℝ) (((-13 : ℚ) / 16) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-27 : ℚ) / 32) : ℝ) (((-13 : ℚ) / 16) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar4
namespace ABCFlow.ExitAdjacentScalar5
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-13 : ℚ) / 16) : ℝ) (((-25 : ℚ) / 32) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-13 : ℚ) / 16) : ℝ) (((-25 : ℚ) / 32) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar5
namespace ABCFlow.ExitAdjacentScalar6
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-25 : ℚ) / 32) : ℝ) (((-3 : ℚ) / 4) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-25 : ℚ) / 32) : ℝ) (((-3 : ℚ) / 4) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar6
namespace ABCFlow.ExitAdjacentScalar7
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-3 : ℚ) / 4) : ℝ) (((-23 : ℚ) / 32) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-3 : ℚ) / 4) : ℝ) (((-23 : ℚ) / 32) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar7
namespace ABCFlow.ExitAdjacentScalar8
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
theorem actual_carry (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-23 : ℚ) / 32) : ℝ) (((-11 : ℚ) / 16) : ℝ)) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 (ExitScalarInitial.parameters ((-5 : ℚ) / 64) u)
      (coverFlow (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
        ((Geometry.rectangles (Geometry.source 1)).chart u)) := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  let ξ := ExitScalarInitial.parameters ((-5 : ℚ) / 64) (u : Plane)
  have hp : ∀ j, ξ j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hq : ∀ j, (ξ j+(gamma j : ℝ)) ∈ oldP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,oldP,gamma,ξ,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hc := ExitScalarInitial.original_cell hface (show (u : Plane) 1 ∈ Set.Icc (-1:ℝ) (-1/2) from
    ⟨by norm_num at ht; linarith [ht.1],by norm_num at ht; linarith [ht.2]⟩)
  have h0 := ExitScalarAssembly.initial16 hc
  rw [ExitScalarInitial.offsets_eq ((-5 : ℚ) / 64) hface] at h0
  have hgamma : gamma = ![1,((-5 : ℚ) / 64)] := by
    ext j; fin_cases j <;> norm_num [gamma]
  rw [← hgamma] at h0
  have hold := oldTransport (ξ := fun j => ξ j+(gamma j:ℝ)) hq (carries_initial h0 oldRow0)
  have hp0 : ∀ j, ξ j ∈ ExitAdjacentReduced.state0.parameters j := by
    intro j; exact RationalInterval.mem_of_included (by fin_cases j <;> decide +kernel) (hp j)
  have hanchor := carries_reanchor (D := N0ReturnTrace.Q0.state64) (γ := gamma) (P := ExitAdjacentReduced.state0.parameters)
    (r := oldRow48) (I := oldI48) (ξ := ξ) hp0 hold
  have hfrozen := carries_freezeFirst (show ξ 0 = 0 by rfl) hanchor
  rw [show freezeFirst (reanchor N0ReturnTrace.Q0.state64 gamma ExitAdjacentReduced.state0.parameters) = ExitAdjacentReduced.state0 from
    by rw [hgamma]; exact ExitScalarInitial.adjacent_reanchor.symm] at hfrozen
  have hfinal := newTransport (ξ := ξ) hp hfrozen
  have hs : Geometry.source (1 : Fin 9) = 0 := by decide +kernel
  simpa only [← Flow.map_add,← Rat.cast_add,nominal_clock,ξ,hs] using hfinal

theorem actual_bound (u : HSet.square) (hface : (u : Plane) 0 = 1)
    (ht : (u : Plane) 1 ∈ Set.Icc (((-23 : ℚ) / 32) : ℝ) (((-11 : ℚ) / 16) : ℝ)) :
    (36790333939088202/10000000000000000 : ℝ) ≤ N0Return.legWindow1.map u 0 := by
  have htr := ht
  norm_num only [Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] at htr
  have hp : ∀ j, ExitScalarInitial.parameters (gamma 1) u j ∈ newP j := by
    intro j; fin_cases j <;> change RationalInterval.Mem _ _
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
    · norm_num [RationalInterval.Mem,newP,gamma,ExitScalarInitial.parameters]
      constructor <;> linarith [htr.1,htr.2]
  have hh := ExitPositionEvent.event_mem N0Return.legWindow1 u 0 tilt
    (N0EventCells.L1Right0.certificate.data.nominalTime : ℝ)
    (D := ExitAdjacentReduced.state63) (P := newP) (ξ := ExitScalarInitial.parameters (gamma 1) u)
    (r := newRow63) (I := newI63) (C := C) (J := J) (A := A) (d := d) (error := height)
    (speed := N0EventCells.L1Right0.certificate.data.speed)
    (W := W) (S0 := S0) (C0 := C0) (S1 := S1) (C1 := C1)
    (actual_carry u hface ht) hp terminal_row nominal_valid world_valid
    sin0_mem cos0_mem sin1_mem cos1_mem field_valid acceleration_valid height_valid
    N0EventCells.L1Right0.time_real (by decide +kernel) N0EventCells.L1Right0.speed_real
    (by decide +kernel : 0 ≤ d) time_valid
  rw [N0Return.legWindow1.map_on_square]
  have hg : (36790333939088202/10000000000000000 : ℝ) ≤
      ((ExitPositionEvent.corrected C J A d).lo : ℝ) := by
    have h : ((36790333939088202/10000000000000000 : ℚ) : ℝ) ≤
        ((ExitPositionEvent.corrected C J A d).lo : ℝ) := Rat.cast_le.mpr final_gate
    simpa only [Rat.cast_div,Rat.cast_ofNat] using h
  exact hg.trans hh.1

end ABCFlow.ExitAdjacentScalar8
