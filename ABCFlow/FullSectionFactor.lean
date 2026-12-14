/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlanarLoop
import ABCFlow.ClosedOrbits
import ABCFlow.Disjointness

/-!
The actual eight-rectangle compact return system and its SFT factor.
The defining relation uses physical equality on the torus. Chart-coordinate
equality is used only to produce orbits, never to restrict the invariant set.
This proves neither injective coding nor hyperbolicity.
-/
set_option autoImplicit false
namespace ABCFlow.FullSectionFactor
open Set

abbrev State := Fin 8 × HSet.square

local instance : CompactSpace HSet.square :=
  isCompact_iff_compactSpace.mp isCompact_Icc

noncomputable def point (x : State) : Torus := rectanglePoint x.1 x.2

theorem point_continuous : Continuous point := by
  apply continuous_prod_of_discrete_left.mpr
  intro i
  exact (rectanglePoint_continuous i).comp continuous_subtype_val

theorem point_mem (x : State) : point x ∈ (Geometry.rectangles x.1).carrier :=
  rectanglePoint_mem _ x.2.property

theorem point_section (x : State) : point x ∈ sectionPlane :=
  (Geometry.rectangles x.1).carrier_section (point_mem x)

theorem point_injective : Function.Injective point := by
  rintro ⟨i, u⟩ ⟨j, v⟩ h
  have hij : i = j := by
    by_contra hij
    exact Set.disjoint_left.mp (rectangles_pairwise_disjoint hij)
      (point_mem (i, u)) (h.symm ▸ point_mem (j, v))
  subst j
  have huv : u = v := Subtype.ext
    (rectanglePoint_injOn i u.property v.property h)
  subst v
  rfl

def sourceLeg (i : Fin 8) : Fin 9 := i.succ

theorem source_sourceLeg (i : Fin 8) : Geometry.source (sourceLeg i) = i := by
  fin_cases i <;> rfl

noncomputable def roof (L : SectionLegData) (x : State) : ℝ :=
  L.time (sourceLeg x.1) x.2

theorem roof_continuous (L : SectionLegData) : Continuous (roof L) := by
  apply continuous_prod_of_discrete_left.mpr
  exact fun i => L.continuous_time (sourceLeg i)

theorem roof_firstReturn (L : SectionLegData) (x : State) :
    IsFirstReturn sectionPlane (point x) (roof L x) := by
  simpa only [source_sourceLeg, point, roof] using L.firstReturn (sourceLeg x.1) x.2

noncomputable def forward (L : SectionLegData) (x : State) : Torus :=
  torusFlow (roof L x) (point x)

theorem forward_continuous (L : SectionLegData) : Continuous (forward L) :=
  torusFlow.cont'.comp ((roof_continuous L).prodMk point_continuous)

def relation (L : SectionLegData) : Set (State × State) :=
  {p | ∃ e : Fin 9, Geometry.source e = p.1.1 ∧
    Geometry.target e = p.2.1 ∧ forward L p.1 = point p.2}

theorem relation_closed (L : SectionLegData) : IsClosed (relation L) := by
  have heq : relation L = ⋃ e : Fin 9,
      {p : State × State | Geometry.source e = p.1.1 ∧
        Geometry.target e = p.2.1 ∧ forward L p.1 = point p.2} := by
    ext p
    simp only [relation, mem_setOf_eq, mem_iUnion]
  rw [heq]
  apply isClosed_iUnion_of_finite
  intro e
  exact (isClosed_eq continuous_const (continuous_fst.comp continuous_fst)).inter
    ((isClosed_eq continuous_const (continuous_fst.comp continuous_snd)).inter
      (isClosed_eq ((forward_continuous L).comp continuous_fst)
        (point_continuous.comp continuous_snd)))

theorem relation_forward_unique (L : SectionLegData) {x y z : State}
    (hy : (x, y) ∈ relation L) (hz : (x, z) ∈ relation L) : y = z := by
  obtain ⟨_, _, _, hy⟩ := hy
  obtain ⟨_, _, _, hz⟩ := hz
  exact point_injective (hy.symm.trans hz)

theorem relation_backward_unique (L : SectionLegData) {x y z : State}
    (hy : (y, x) ∈ relation L) (hz : (z, x) ∈ relation L) : y = z := by
  obtain ⟨_, _, _, hy⟩ := hy
  obtain ⟨_, _, _, hz⟩ := hz
  apply point_injective
  exact ((roof_firstReturn L y).previous_unique (point_section y) (point_section z)
    (roof_firstReturn L z) (hy.trans hz.symm)).1

abbrev Orbit (L : SectionLegData) := ClosedOrbits.orbits (relation L)

noncomputable def evaluate (L : SectionLegData) (x : Orbit L) : Torus := point (x.val 0)

theorem evaluate_continuous (L : SectionLegData) : Continuous (evaluate L) :=
  point_continuous.comp ((continuous_apply 0).comp continuous_subtype_val)

theorem evaluate_injective (L : SectionLegData) : Function.Injective (evaluate L) :=
  point_injective.comp (ClosedOrbits.eval_zero_injective
    (relation_forward_unique L) (relation_backward_unique L))

noncomputable def invariantSet (L : SectionLegData) : Set Torus := range (evaluate L)

theorem invariantSet_compact (L : SectionLegData) : IsCompact (invariantSet L) := by
  letI : CompactSpace (Orbit L) := isCompact_iff_compactSpace.mp
    (ClosedOrbits.orbits_compact (relation_closed L))
  exact isCompact_range (evaluate_continuous L)

/-- A statement in physical torus points, independent of coordinate selections
or the particular certified functions used to present the first returns. -/
def HasFullPhysicalOrbit (x : Torus) : Prop :=
  ∃ q : ℤ → Torus, q 0 = x ∧ ∀ n, ∃ e : Fin 9,
    q n ∈ (Geometry.rectangles (Geometry.source e)).carrier ∧
    q (n + 1) ∈ (Geometry.rectangles (Geometry.target e)).carrier ∧
    ∃ t : ℝ, IsFirstReturn sectionPlane (q n) t ∧ torusFlow t (q n) = q (n + 1)

theorem mem_invariantSet_iff (L : SectionLegData) (x : Torus) :
    x ∈ invariantSet L ↔ HasFullPhysicalOrbit x := by
  constructor
  · rintro ⟨o, rfl⟩
    refine ⟨fun n => point (o.val n), rfl, ?_⟩
    intro n
    obtain ⟨e, hs, ht, hf⟩ := o.property n
    refine ⟨e, ?_, ?_, roof L (o.val n), roof_firstReturn L (o.val n), hf⟩
    · simpa only [hs] using point_mem (o.val n)
    · simpa only [ht] using point_mem (o.val (n + 1))
  · rintro ⟨q, hq0, hq⟩
    choose e hsource htarget t hfirst hflow using hq
    have hcoords : ∀ n, ∃ u : HSet.square,
        rectanglePoint (Geometry.source (e n)) u = q n := by
      intro n
      obtain ⟨u, hu, he⟩ := hsource n
      exact ⟨⟨u, hu⟩, he⟩
    choose u hu using hcoords
    let s : ℤ → State := fun n => (Geometry.source (e n), u n)
    have hpoint (n : ℤ) : point (s n) = q n := hu n
    have hadj (n : ℤ) : Geometry.target (e n) = Geometry.source (e (n + 1)) := by
      by_contra hne
      exact Set.disjoint_left.mp (rectangles_pairwise_disjoint hne)
        (htarget n) (hsource (n + 1))
    have hrel (n : ℤ) : (s n, s (n + 1)) ∈ relation L := by
      refine ⟨e n, rfl, hadj n, ?_⟩
      have hr := roof_firstReturn L (s n)
      rw [hpoint] at hr
      have htime := hr.time_unique (hfirst n)
      change torusFlow (roof L (s n)) (point (s n)) = point (s (n + 1))
      rw [hpoint, hpoint, htime]
      exact hflow n
    exact ⟨⟨s, hrel⟩, (hpoint 0).trans hq0⟩

noncomputable def evaluateHomeomorph (L : SectionLegData) :
    Orbit L ≃ₜ invariantSet L := by
  letI : CompactSpace (Orbit L) := isCompact_iff_compactSpace.mp
    (ClosedOrbits.orbits_compact (relation_closed L))
  apply Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofInjective (evaluate L) (evaluate_injective L))
  exact (evaluate_continuous L).subtype_mk _

noncomputable def returnMap (L : SectionLegData) : invariantSet L ≃ₜ invariantSet L :=
  (evaluateHomeomorph L).symm.trans
    ((ClosedOrbits.shift (relation L)).trans (evaluateHomeomorph L))

noncomputable def returnTime (L : SectionLegData) (x : invariantSet L) : ℝ :=
  roof L (((evaluateHomeomorph L).symm x).val 0)

theorem returnTime_continuous (L : SectionLegData) : Continuous (returnTime L) :=
  (roof_continuous L).comp ((continuous_apply 0).comp
    (continuous_subtype_val.comp (evaluateHomeomorph L).symm.continuous))

theorem return_firstReturn (L : SectionLegData) (x : invariantSet L) :
    IsFirstReturn sectionPlane x (returnTime L x) := by
  have h := roof_firstReturn L (((evaluateHomeomorph L).symm x).val 0)
  have hx : point (((evaluateHomeomorph L).symm x).val 0) = x :=
    congrArg Subtype.val ((evaluateHomeomorph L).apply_symm_apply x)
  simpa only [hx, returnTime] using h

theorem returnMap_eq_flow (L : SectionLegData) (x : invariantSet L) :
    torusFlow (returnTime L x) x = returnMap L x := by
  let o := (evaluateHomeomorph L).symm x
  obtain ⟨e, hs, ht, hf⟩ := o.property 0
  have hx : point (o.val 0) = x :=
    congrArg Subtype.val ((evaluateHomeomorph L).apply_symm_apply x)
  change torusFlow (roof L (o.val 0)) x = point (o.val (0 + 1))
  rw [← hx]
  exact hf

def admissible : Set (ℤ → Fin 8) :=
  {a | ∀ n, ∃ e : Fin 9, Geometry.source e = a n ∧ Geometry.target e = a (n + 1)}

def symbolicShift : admissible ≃ₜ admissible where
  toFun a := ⟨fun n => a.val (n + 1), fun n => by
    simpa only [add_assoc] using a.property (n + 1)⟩
  invFun a := ⟨fun n => a.val (n - 1), fun n => by
    simpa using a.property (n - 1)⟩
  left_inv a := by apply Subtype.ext; funext n; simp
  right_inv a := by apply Subtype.ext; funext n; simp
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun n => (continuous_apply (n + 1)).comp continuous_subtype_val
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun n => (continuous_apply (n - 1)).comp continuous_subtype_val

def orbitCode (L : SectionLegData) (x : Orbit L) : admissible :=
  ⟨fun n => (x.val n).1, fun n => by
    obtain ⟨e, hs, ht, _⟩ := x.property n
    exact ⟨e, hs, ht⟩⟩

theorem orbitCode_continuous (L : SectionLegData) : Continuous (orbitCode L) :=
  (ClosedOrbits.code_continuous (R := relation L) continuous_fst).subtype_mk _

theorem orbitCode_surjective (L : SectionLegData) : Function.Surjective (orbitCode L) := by
  intro a
  choose w hs ht using a.property
  obtain ⟨u, hu⟩ := PlanarCrossing.exists_full_itinerary
    (fun n => L.map (w n)) (fun n => L.covers (w n))
  have hrel (n : ℤ) : ((a.val n, u n), (a.val (n + 1), u (n + 1))) ∈ relation L := by
    refine ⟨w n, hs n, ht n, ?_⟩
    have hfirst : IsFirstReturn sectionPlane (point (a.val n, u n)) (L.time (w n) (u n)) := by
      simpa only [hs n, point] using L.firstReturn (w n) (u n)
    have htime := (roof_firstReturn L (a.val n, u n)).time_unique hfirst
    change torusFlow (roof L (a.val n, u n)) (rectanglePoint (a.val n) (u n)) =
      rectanglePoint (a.val (n + 1)) (u (n + 1))
    rw [htime, ← hs n, L.map_eq_flow, hu n, ht n]
  refine ⟨⟨fun n => (a.val n, u n), hrel⟩, ?_⟩
  apply Subtype.ext
  rfl

noncomputable def code (L : SectionLegData) (x : invariantSet L) : admissible :=
  orbitCode L ((evaluateHomeomorph L).symm x)

theorem code_continuous (L : SectionLegData) : Continuous (code L) :=
  (orbitCode_continuous L).comp (evaluateHomeomorph L).symm.continuous

theorem code_surjective (L : SectionLegData) : Function.Surjective (code L) :=
  (orbitCode_surjective L).comp (evaluateHomeomorph L).symm.surjective

theorem code_semiconj (L : SectionLegData) :
    Function.Semiconj (code L) (returnMap L) symbolicShift := by
  intro x
  apply Subtype.ext
  change (fun n => (((evaluateHomeomorph L).symm
    ((evaluateHomeomorph L) (ClosedOrbits.shift (relation L)
      ((evaluateHomeomorph L).symm x)))).val n).1) = _
  rw [(evaluateHomeomorph L).symm_apply_apply]
  rfl

end ABCFlow.FullSectionFactor

