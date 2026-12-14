/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FullSectionFactor
import ABCFlow.ConeUniqueness

/-! Compact physical return system defined by the exact chart transitions.
The cone premise remains explicit. Torus equality is never used to infer
lifted chart equality. -/
set_option autoImplicit false
namespace ABCFlow.ChartSymbolicSystem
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
    Geometry.target e = p.2.1 ∧ L.map e p.1.2 = (p.2.2 : Plane)}

theorem relation_closed (L : SectionLegData) : IsClosed (relation L) := by
  have heq : relation L = ⋃ e : Fin 9,
      {p : State × State | Geometry.source e = p.1.1 ∧
        Geometry.target e = p.2.1 ∧ L.map e p.1.2 = (p.2.2 : Plane)} := by
    ext p
    simp only [relation, mem_setOf_eq, mem_iUnion]
  rw [heq]
  apply isClosed_iUnion_of_finite
  intro e
  exact (isClosed_eq continuous_const (continuous_fst.comp continuous_fst)).inter
    ((isClosed_eq continuous_const (continuous_fst.comp continuous_snd)).inter
      (isClosed_eq ((L.map_continuous e).comp (continuous_snd.comp continuous_fst))
        (continuous_subtype_val.comp (continuous_snd.comp continuous_snd))))

theorem relation_subset_physical (L : SectionLegData) :
    relation L ⊆ FullSectionFactor.relation L := by
  rintro ⟨x, y⟩ ⟨e, hs, ht, hmap⟩
  refine ⟨e, hs, ht, ?_⟩
  have hfirst : IsFirstReturn sectionPlane (point x) (L.time e x.2) := by
    simpa only [point, hs] using L.firstReturn e x.2
  have htime := (roof_firstReturn L x).time_unique hfirst
  change torusFlow (roof L x) (rectanglePoint x.1 x.2) = rectanglePoint y.1 y.2
  rw [htime, ← hs, L.map_eq_flow, hmap, ht]

theorem relation_forward_unique (L : SectionLegData) {x y z : State}
    (hy : (x, y) ∈ relation L) (hz : (x, z) ∈ relation L) : y = z :=
  FullSectionFactor.relation_forward_unique L
    (relation_subset_physical L hy) (relation_subset_physical L hz)

theorem relation_backward_unique (L : SectionLegData) {x y z : State}
    (hy : (y, x) ∈ relation L) (hz : (z, x) ∈ relation L) : y = z :=
  FullSectionFactor.relation_backward_unique L
    (relation_subset_physical L hy) (relation_subset_physical L hz)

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
  obtain ⟨e, hs, ht, hf⟩ := relation_subset_physical L (o.property 0)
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
    exact ⟨w n, hs n, ht n, hu n⟩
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

/-- A cone premise for the actual chart maps, not an alias for conjugacy. -/
def SecantCone (L : SectionLegData) (ε : ℝ) : Prop :=
  ∀ e : Fin 9, ∀ u v : HSet.square,
    ε * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (L.map e v - L.map e u) -
        ConeUniqueness.quadratic ((v : Plane) - u)

theorem edge_determined (e f : Fin 9)
    (hs : Geometry.source e = Geometry.source f)
    (ht : Geometry.target e = Geometry.target f) : e = f := by
  have h : ∀ e f : Fin 9, Geometry.source e = Geometry.source f →
      Geometry.target e = Geometry.target f → e = f := by decide
  exact h e f hs ht

theorem orbitCode_injective (L : SectionLegData) {ε : ℝ}
    (hε : 0 < ε) (hc : SecantCone L ε) : Function.Injective (orbitCode L) := by
  intro x y hcode
  have hvertex (n : ℤ) : (x.val n).1 = (y.val n).1 :=
    congrArg (fun a : admissible => a.val n) hcode
  have hstep (n : ℤ) : ε * ConeUniqueness.energy
      (((x.val n).2 : Plane) - (y.val n).2) ≤
      ConeUniqueness.quadratic (((x.val (n + 1)).2 : Plane) - (y.val (n + 1)).2) -
        ConeUniqueness.quadratic (((x.val n).2 : Plane) - (y.val n).2) := by
    obtain ⟨e, hes, het, hemap⟩ := x.property n
    obtain ⟨f, hfs, hft, hfmap⟩ := y.property n
    have hef : e = f := edge_determined e f
      (hes.trans ((hvertex n).trans hfs.symm))
      (het.trans ((hvertex (n + 1)).trans hft.symm))
    subst f
    have h := hc e (y.val n).2 (x.val n).2
    rw [hemap, hfmap] at h
    exact h
  have hbounds (o : Orbit L) (n : ℤ) (i : Fin 2) : |(o.val n).2.val i| ≤ 1 := by
    exact abs_le.mpr ⟨(o.val n).2.property.1 i, (o.val n).2.property.2 i⟩
  have hcoords := ConeUniqueness.square_itinerary_unique
    (fun n => ((x.val n).2 : Plane)) (fun n => ((y.val n).2 : Plane)) ε hε
    (hbounds x) (hbounds y) hstep
  apply Subtype.ext
  funext n
  exact Prod.ext (hvertex n) (Subtype.ext (congrFun hcoords n))

theorem code_injective (L : SectionLegData) {ε : ℝ}
    (hε : 0 < ε) (hc : SecantCone L ε) : Function.Injective (code L) :=
  (orbitCode_injective L hε hc).comp (evaluateHomeomorph L).symm.injective

noncomputable def codeHomeomorph (L : SectionLegData) {ε : ℝ}
    (hε : 0 < ε) (hc : SecantCone L ε) : invariantSet L ≃ₜ admissible := by
  letI : CompactSpace (invariantSet L) := isCompact_iff_compactSpace.mp
    (invariantSet_compact L)
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (code L) ⟨code_injective L hε hc, code_surjective L⟩)
    (code_continuous L)

theorem codeHomeomorph_semiconj (L : SectionLegData) {ε : ℝ}
    (hε : 0 < ε) (hc : SecantCone L ε) :
    Function.Semiconj (codeHomeomorph L hε hc) (returnMap L) symbolicShift :=
  code_semiconj L

end ABCFlow.ChartSymbolicSystem


