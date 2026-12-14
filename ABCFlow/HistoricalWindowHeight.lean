/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalCrossingSpeed
import ABCFlow.HistoricalDepartureCertificate

/-! Height estimates on the original closed historical time windows, derived
from actual event enclosures, the global speed bound, and scalar monotonicity. -/
set_option autoImplicit false
namespace ABCFlow.HistoricalWindowHeight
open Set HistoricalCrossingSpeed HistoricalDepartureCertificate

theorem precise_speed (e : Fin 9) (b : Fin 2) {u : Plane} (hu : u ∈ HSet.square)
    {t : ℝ} (ht : t ∈ HistoricalCrossingDomains.crossing e b) :
    ((EventWindowTimeExtension.speedBox (event e) (extension e b)).lo:ℝ) ≤
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) 2 := by
  have hD := event_encloses e
  have hx : (Geometry.rectangles (Geometry.source e)).chart u ∈
      (Geometry.rectangles (Geometry.source e)).chart '' HSet.square := ⟨u,hu,rfl⟩
  have hP := hD.tube _ hx ((event e).left:ℝ)
    ⟨le_rfl,by exact_mod_cast (EventWindowCertificate.valid_of_check (event_accepted e)).2.1⟩
  exact (EventWindowTimeExtension.speed_mem (of_decide_eq_true (gates e b)) hP
    ((event e).field_mem (event_accepted e) hP 2)
    (by rw [(domains e b).1,(domains e b).2]; exact ⟨ht.1,ht.2⟩)).1

theorem near_speed_nonneg (e : Fin 9) (T : TrigBoxes)
    (hT : T.Valid (fun i => ((event e).tubeBox i).pad (1/2)))
    (hF : 0 ≤ ((T.sin 1).add (T.cos 0)).lo)
    {u : Plane} (hu : u ∈ HSet.square) {t : ℝ}
    (ht : |t-((event e).left:ℝ)| ≤ 1/4) :
    0 ≤ field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) 2 := by
  have hD := event_encloses e
  have hx : (Geometry.rectangles (Geometry.source e)).chart u ∈
      (Geometry.rectangles (Geometry.source e)).chart '' HSet.square := ⟨u,hu,rfl⟩
  have hP := hD.tube _ hx ((event e).left:ℝ)
    ⟨le_rfl,by exact_mod_cast (EventWindowCertificate.valid_of_check (event_accepted e)).2.1⟩
  have hh := LocalEventAcceleration.local_position_mem (d := 1/4) hP (by simpa using ht)
  have hp : ∀ i, coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) i ∈
      ((event e).tubeBox i).pad (1/2) := by convert! hh using 1 <;> norm_num
  obtain ⟨hs,hc⟩ := TrigBoxes.sound hT hp
  exact (Rat.cast_nonneg.mpr hF).trans (RationalInterval.add_mem (hs 1) (hc 0)).1

theorem late_height (e : Fin 9) (b : Fin 2) (L : ℚ)
    (horder : (event e).left ≤ (HistoricalCrossingDomains.poststart e b).hi)
    (hL : L ≤ ((event e).leftBox 2).lo-
      2*((HistoricalCrossingDomains.poststart e b).hi-(event e).left))
    {u : Plane} (hu : u ∈ HSet.square) {t : ℝ}
    (ht : t ∈ Icc ((event e).left:ℝ) ((HistoricalCrossingDomains.poststart e b).hi:ℝ)) :
    (L:ℝ) ≤ coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 := by
  have hP := (event_encloses e).left _ ⟨u,hu,rfl⟩
  have hd : |t-((event e).left:ℝ)| ≤
      (((HistoricalCrossingDomains.poststart e b).hi-(event e).left:ℚ):ℝ) := by
    rw [abs_of_nonneg (sub_nonneg.mpr ht.1)]
    push_cast
    linarith [ht.2]
  have hh := (LocalEventAcceleration.local_position_mem hP hd 2).1
  have hl : (L:ℝ) ≤ (((event e).leftBox 2).pad
      (2*((HistoricalCrossingDomains.poststart e b).hi-(event e).left))).lo := by
    exact_mod_cast hL
  exact hl.trans hh

theorem before_cut_height (e : Fin 9) (b : Fin 2) (T : TrigBoxes) (a H : ℚ)
    (hT : T.Valid (fun i => ((event e).tubeBox i).pad (1/2)))
    (hF : 0 ≤ ((T.sin 1).add (T.cos 0)).lo)
    (ha : (event e).left-1/4 ≤ a)
    (hc : (HistoricalCrossingDomains.prewindow e b).hi ≤ (event e).left)
    (hcross : (HistoricalCrossingDomains.crossing e b).lo =
      (HistoricalCrossingDomains.prewindow e b).hi)
    (hleft : (event e).left ≤ (HistoricalCrossingDomains.crossing e b).hi)
    {u : Plane} (hu : u ∈ HSet.square)
    (hH : coverFlow ((event e).left:ℝ) ((Geometry.rectangles (Geometry.source e)).chart u) 2 ≤ (H:ℝ))
    {t : ℝ} (ht : t ∈ Icc (a:ℝ) ((HistoricalCrossingDomains.prewindow e b).hi:ℝ)) :
    coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 ≤
      (H:ℝ)-(EventWindowTimeExtension.speedBox (event e) (extension e b)).lo*
        ((event e).left-(HistoricalCrossingDomains.prewindow e b).hi) := by
  let x := (Geometry.rectangles (Geometry.source e)).chart u
  have hc' : ((HistoricalCrossingDomains.prewindow e b).hi:ℝ) ≤ (event e).left := by exact_mod_cast hc
  have hend := HistoricalHeightTools.endpoint_height_upper x hc' hH (fun r hr =>
    precise_speed e b hu (show r ∈ HistoricalCrossingDomains.crossing e b from
      ⟨by rw [hcross]; exact hr.1,hr.2.trans (by exact_mod_cast hleft)⟩))
  have hg := HistoricalHeightTools.growth
    (fun r => (hasDerivAt_pi.mp (coverFlow_hasDerivAt x r)) 2) ht.2
    (C := 0) (fun r hr => near_speed_nonneg e T hT hF hu (by
      apply abs_le.mpr
      have ha' : ((event e).left:ℝ)-1/4 ≤ a := by
        have hh : (((event e).left-1/4:ℚ):ℝ) ≤ (a:ℝ) := Rat.cast_le.mpr ha
        norm_num only [Rat.cast_sub,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] at hh
        exact hh
      exact ⟨by linarith [ht.1,hr.1],by linarith [hr.2]⟩))
  simp only [zero_mul,add_zero] at hg
  exact hg.trans hend

end ABCFlow.HistoricalWindowHeight
