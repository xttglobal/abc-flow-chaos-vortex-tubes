/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledRecurrenceSign
import ABCFlow.ScaledTrigInterval
import ABCFlow.ScaledPolynomial
import ABCFlow.CertificateAssembly
import ABCFlow.QuadraticTangentTrace

/-!
Reusable integer arithmetic for cone traces.

The checker retains every existing rational obligation, replacing the expensive
recurrences and polynomial evaluations by their proved scaled counterparts.
`Binding` is a proof obligation, not a Boolean hash comparison: a decoder must
construct the certificate from these exact tables and discharge it by reduction.
Runtime success does not construct a kernel proof of any concrete check result.
-/

set_option autoImplicit false
namespace ABCFlow.FastConeStep
open ScaledJetChecker

def scale : ℕ := 18446744073709551616
theorem scale_pos : 0 < scale := by decide

/-- Array-backed readers supply `arrayTable` here. Tables can be shared by exact
reference across steps, while time and enclosure checks remain per-step. -/
structure Tables where
  sin : Table
  cos : Table
  variationSin : Fin 8 → Table
  variationCos : Fin 8 → Table
  hessianSin : Fin 3 → Table
  hessianCos : Fin 3 → Table

def Binding (c : QuadraticTangentStepCertificate) (t : Tables) : Prop :=
  c.position.base.position.sinTable = rationalTable scale t.sin ∧
  c.position.base.position.cosTable = rationalTable scale t.cos ∧
  (∀ j, c.position.base.sinTable j = rationalTable scale (t.variationSin j)) ∧
  (∀ j, c.position.base.cosTable j = rationalTable scale (t.variationCos j)) ∧
  (∀ j, c.position.hessianSin j = rationalTable scale (t.hessianSin j)) ∧
  (∀ j, c.position.hessianCos j = rationalTable scale (t.hessianCos j))

/-- Integer endpoint comparisons, with exact common denominators. -/
def Padded (n : ℕ) (X : JetChecker.Box) (S C : Table) (T : RationalInterval)
    (i : Fin 3) (r : ℚ) (J : RationalInterval) : Prop :=
  (ScaledPolynomial.padded n X S C scale T i r).Included
    (ScaledInterval.ofRational J) (ScaledPolynomial.paddedScale n X scale T i r)
    (ScaledInterval.rationalScale J)

instance (n : ℕ) (X : JetChecker.Box) (S C : Table) (T : RationalInterval)
    (i : Fin 3) (r : ℚ) (J : RationalInterval) : Decidable (Padded n X S C T i r J) := by
  unfold Padded
  infer_instance

def PositionValid (p : FlowStepCertificate) (S C : Table) : Prop :=
  0 ≤ p.time ∧ ScaledRecurrenceSign.Position.Valid p.order scale S C ∧
  (∀ i : Fin 3,
    (ScaledTrigInterval.reducedSin p.trigOrder (p.initialBox i) (p.winding i) (p.reflect i)).Included
      (S 0 i) (ScaledTrigInterval.reducedScale p.trigOrder (p.initialBox i) (p.winding i) (p.reflect i)) scale ∧
    (ScaledTrigInterval.reducedCos p.trigOrder (p.initialBox i) (p.winding i) (p.reflect i)).Included
      (C 0 i) (ScaledTrigInterval.reducedScale p.trigOrder (p.initialBox i) (p.winding i) (p.reflect i)) scale) ∧
  (∀ i : Fin 3, Padded (p.order + 1) p.initialBox S C (RationalInterval.point p.time) i
    (JetChecker.remainderRadius (p.order + 1) (RationalInterval.point p.time)) (p.outputBox i)) ∧
  (∀ i : Fin 3, Padded (p.order + 1) p.initialBox S C ⟨0, p.time⟩ i
    (JetChecker.remainderRadius (p.order + 1) ⟨0, p.time⟩) (p.tubeBox i))

instance (p : FlowStepCertificate) (S C : Table) : Decidable (PositionValid p S C) := by
  unfold PositionValid
  infer_instance

theorem position_sound (p : FlowStepCertificate) (S C : Table)
    (hs : p.sinTable = rationalTable scale S) (hc : p.cosTable = rationalTable scale C)
    (h : PositionValid p S C) : p.check = true := by
  rcases h with ⟨ht, hj, hi, ho, hu⟩
  apply p.check_of_parts ht
  · rw [hs, hc]
    exact (ScaledJetChecker.valid_iff _ scale_pos S C).mpr
      ((ScaledRecurrenceSign.Position.valid_iff _ _ S C).mpr hj)
  · intro i
    constructor
    · rw [hs]
      exact (ScaledTrigInterval.reducedSin_included_iff _ _ _ _ _ scale_pos).mpr (hi i).1
    · rw [hc]
      exact (ScaledTrigInterval.reducedCos_included_iff _ _ _ _ _ scale_pos).mpr (hi i).2
  · intro i
    rw [hs, hc]
    exact (ScaledPolynomial.step_included_iff _ _ S C scale_pos _ i _).mpr (ho i)
  · intro i
    rw [hs, hc]
    exact (ScaledPolynomial.step_included_iff _ _ S C scale_pos _ i _).mpr (hu i)

def VariationValid (v : VariationalStepCertificate) (S C DS DC : Table) : Prop :=
  TrigInterval.magnitude (RationalInterval.point v.position.time) < 1 / 2 ∧
  TrigInterval.magnitude ⟨0, v.position.time⟩ < 1 / 2 ∧
  ScaledRecurrenceSign.Variation.Valid v.position.order scale S C DS DC ∧
  v.InputValid ∧
  (∀ i : Fin 3, Padded (v.position.order + 1) v.directionBox DS DC
    (RationalInterval.point v.position.time) i
    (VariationalChecker.remainderRadius (v.position.order + 1) v.directionBox
      (RationalInterval.point v.position.time)) (v.outputDirectionBox i)) ∧
  (∀ i : Fin 3, Padded (v.position.order + 1) v.directionBox DS DC ⟨0, v.position.time⟩ i
    (VariationalChecker.remainderRadius (v.position.order + 1) v.directionBox
      ⟨0, v.position.time⟩) (v.tubeDirectionBox i))

instance (v : VariationalStepCertificate) (S C DS DC : Table) :
    Decidable (VariationValid v S C DS DC) := by
  unfold VariationValid VariationalStepCertificate.InputValid
  infer_instance

theorem variation_sound (v : VariationalStepCertificate) (S C DS DC : Table)
    (hs : v.position.sinTable = rationalTable scale S)
    (hc : v.position.cosTable = rationalTable scale C)
    (hds : v.sinTable = rationalTable scale DS)
    (hdc : v.cosTable = rationalTable scale DC)
    (h : VariationValid v S C DS DC) : v.Valid := by
  rcases h with ⟨ht, hu, hj, hi, ho, hb⟩
  refine ⟨ht, hu, ?_, hi, ?_, ?_⟩
  · rw [hs, hc, hds, hdc]
    exact (ScaledVariationalChecker.valid_iff _ scale_pos S C DS DC).mpr
      ((ScaledRecurrenceSign.Variation.valid_iff _ _ S C DS DC).mpr hj)
  · intro i
    rw [hds, hdc]
    exact (ScaledPolynomial.variational_step_included_iff _ _ DS DC scale_pos _ i _).mpr (ho i)
  · intro i
    rw [hds, hdc]
    exact (ScaledPolynomial.variational_step_included_iff _ _ DS DC scale_pos _ i _).mpr (hb i)

def HessianValid {m : ℕ} {b : AffineStepCertificate m} (v : HessianStepCertificate b)
    (S C AS AC BS BC QS QC : Table) : Prop :=
  ScaledRecurrenceSign.Hessian.Valid b.position.order scale S C AS AC BS BC QS QC ∧
  v.InputValid ∧
  (∀ i : Fin 3, Padded (b.position.order + 1) (fun _ => RationalInterval.point 0) QS QC
    (RationalInterval.point b.position.time) i
    (SecondVariationalChecker.remainderRadius (b.position.order + 1)
      (b.variation v.left).directionBox (b.variation v.right).directionBox
      (RationalInterval.point b.position.time)) (v.outputBox i)) ∧
  (∀ i : Fin 3, Padded (b.position.order + 1) (fun _ => RationalInterval.point 0) QS QC
    ⟨0, b.position.time⟩ i
    (SecondVariationalChecker.remainderRadius (b.position.order + 1)
      (b.variation v.left).directionBox (b.variation v.right).directionBox
      ⟨0, b.position.time⟩) (v.tubeBox i))

instance {m : ℕ} {b : AffineStepCertificate m} (v : HessianStepCertificate b)
    (S C AS AC BS BC QS QC : Table) : Decidable (HessianValid v S C AS AC BS BC QS QC) := by
  unfold HessianValid HessianStepCertificate.InputValid
  infer_instance

theorem hessian_sound {m : ℕ} {b : AffineStepCertificate m} (v : HessianStepCertificate b)
    (S C AS AC BS BC QS QC : Table)
    (hs : b.position.sinTable = rationalTable scale S)
    (hc : b.position.cosTable = rationalTable scale C)
    (has : b.sinTable v.left = rationalTable scale AS)
    (hac : b.cosTable v.left = rationalTable scale AC)
    (hbs : b.sinTable v.right = rationalTable scale BS)
    (hbc : b.cosTable v.right = rationalTable scale BC)
    (hqs : v.sinTable = rationalTable scale QS)
    (hqc : v.cosTable = rationalTable scale QC)
    (h : HessianValid v S C AS AC BS BC QS QC) : v.Valid := by
  rcases h with ⟨hj, hi, ho, hu⟩
  refine ⟨?_, hi, ?_, ?_⟩
  · rw [hs, hc, has, hac, hbs, hbc, hqs, hqc]
    exact (ScaledSecondVariationalChecker.valid_iff _ scale_pos S C AS AC BS BC QS QC).mpr
      ((ScaledRecurrenceSign.Hessian.valid_iff _ _ S C AS AC BS BC QS QC).mpr hj)
  · intro i
    rw [hqs, hqc]
    exact (ScaledPolynomial.hessian_step_included_iff _ _ _ QS QC scale_pos _ i _).mpr (ho i)
  · intro i
    rw [hqs, hqc]
    exact (ScaledPolynomial.hessian_step_included_iff _ _ _ QS QC scale_pos _ i _).mpr (hu i)

/-- The smaller rational obligations stay literal, including frame identities,
inverse validity, quadratic/tangent remainders and whole time tubes. -/
def ResidualValid (c : QuadraticTangentStepCertificate) : Prop :=
  TrigInterval.magnitude (RationalInterval.point c.position.base.position.time) < 1 / 3 ∧
  (∀ i : Fin 3, (c.position.base.remainderCandidate i).Included (c.position.base.outputRemainder i)) ∧
  c.position.base.inputFrame = c.position.inputFrame ∧
  (∀ i : Fin 3, (RationalInterval.point (c.position.input.center i)).Included
    (c.position.base.position.initialBox i)) ∧
  (∀ j : Fin 2, (c.position.input.parameters j).Included (c.position.output.parameters j)) ∧
  c.position.recenter.InverseValid ∧
  (∀ j : Fin 3, (c.position.transformedRemainder (c.position.inverse j)).Included
    (c.position.output.remainderBox j)) ∧
  (∀ i : Fin 3, (c.position.tubeCandidate i).Included (c.position.tubeBox i)) ∧ c.Valid

instance (c : QuadraticTangentStepCertificate) : Decidable (ResidualValid c) := by
  unfold ResidualValid FrameRecenterCertificate.InverseValid
  infer_instance

def Valid (c : QuadraticTangentStepCertificate) (t : Tables) : Prop :=
  PositionValid c.position.base.position t.sin t.cos ∧
  (∀ j : Fin 8, VariationValid (c.position.base.variation j) t.sin t.cos
    (t.variationSin j) (t.variationCos j)) ∧
  (∀ j : Fin 3, HessianValid (c.position.hessian j) t.sin t.cos
    (t.variationSin (c.position.hessian j).left) (t.variationCos (c.position.hessian j).left)
    (t.variationSin (c.position.hessian j).right) (t.variationCos (c.position.hessian j).right)
    (t.hessianSin j) (t.hessianCos j)) ∧ ResidualValid c

instance (c : QuadraticTangentStepCertificate) (t : Tables) : Decidable (Valid c t) := by
  unfold Valid
  infer_instance

def check (c : QuadraticTangentStepCertificate) (t : Tables) : Bool := decide (Valid c t)

theorem sound (c : QuadraticTangentStepCertificate) (t : Tables)
    (binding : Binding c t) (accepted : check c t = true) : c.check = true := by
  rcases binding with ⟨hs, hc, hds, hdc, hqs, hqc⟩
  have h : Valid c t := of_decide_eq_true accepted
  rcases h with ⟨hp, hv, hh, ht, hr, hf, hi, hparams, hinv, hrem, htube, htan⟩
  have hp' := position_sound _ _ _ hs hc hp
  have hv' (j : Fin 8) : (c.position.base.variation j).Valid :=
    variation_sound _ _ _ _ _ hs hc (hds j) (hdc j) (hv j)
  have hh' (j : Fin 3) : (c.position.hessian j).Valid :=
    hessian_sound _ _ _ _ _ _ _ _ _ hs hc
      (hds _) (hdc _) (hds _) (hdc _) (hqs j) (hqc j) (hh j)
  exact c.check_of_parts
    (c.position.check_of_parts
      (c.position.base.check_of_parts hp' ⟨ht, hv', hr⟩)
      ⟨hf, hi, hparams, hh', hinv, hrem, htube⟩) htan

/-- Exact raw arrays. The reader rejects incomplete tables; the mathematical
table has the established zero extension beyond the stored coefficient rows. -/
structure PackedTables where
  sin : Array ScaledJetChecker.Box
  cos : Array ScaledJetChecker.Box
  variationSin : Fin 8 → Array ScaledJetChecker.Box
  variationCos : Fin 8 → Array ScaledJetChecker.Box
  hessianSin : Fin 3 → Array ScaledJetChecker.Box
  hessianCos : Fin 3 → Array ScaledJetChecker.Box

def PackedTables.decode (t : PackedTables) : Tables where
  sin := arrayTable t.sin
  cos := arrayTable t.cos
  variationSin j := arrayTable (t.variationSin j)
  variationCos j := arrayTable (t.variationCos j)
  hessianSin j := arrayTable (t.hessianSin j)
  hessianCos j := arrayTable (t.hessianCos j)

/-- No coefficient tables or duplicated source state in the per-step body.
In particular, time is data on this step, never a producer global. -/
structure StepData where
  order : ℕ
  trigOrder : ℕ
  time : ℚ
  initialBox : JetChecker.Box
  positionOutput : JetChecker.Box
  positionTube : JetChecker.Box
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool
  centerError : JetChecker.Box
  derivativeOutput : Fin 8 → JetChecker.Box
  derivativeTube : Fin 8 → JetChecker.Box
  hessianOutput : Fin 3 → JetChecker.Box
  hessianTube : Fin 3 → JetChecker.Box
  inverse : Fin 3 → RationalVector
  tube : JetChecker.Box
  tangentTube : Fin 2 → JetChecker.Box

structure PackedStep where
  initial : QuadraticTangentState
  final : QuadraticTangentState
  tables : PackedTables
  data : StepData

/-- Fixed zero affine parameters and zero affine output frame match the
quadratic producer. The quadratic parameters and output frames remain in
`initial`/`final`; they are not erased. -/
def PackedStep.decode (p : PackedStep) : QuadraticTangentStepCertificate where
  position := {
    input := p.initial.position
    output := p.final.position
    base := {
      position := {
        order := p.data.order
        trigOrder := p.data.trigOrder
        time := p.data.time
        initialBox := p.data.initialBox
        outputBox := p.data.positionOutput
        tubeBox := p.data.positionTube
        winding := p.data.winding
        reflect := p.data.reflect
        sinTable := rationalTable scale p.tables.decode.sin
        cosTable := rationalTable scale p.tables.decode.cos }
      inputFrame := fun j => Fin.addCases (m := 5) (n := 3)
        p.initial.position.affineHull.frame p.initial.position.remainderFrame j
      parameters := fun _ => RationalInterval.point 0
      outputCenter := p.final.position.center
      outputFrame := fun _ => 0
      outputRemainder := p.data.centerError
      derivativeBox := p.data.derivativeOutput
      derivativeTube := p.data.derivativeTube
      sinTable j := rationalTable scale (p.tables.decode.variationSin j)
      cosTable j := rationalTable scale (p.tables.decode.variationCos j) }
    hessianSin j := rationalTable scale (p.tables.decode.hessianSin j)
    hessianCos j := rationalTable scale (p.tables.decode.hessianCos j)
    hessianBox := p.data.hessianOutput
    hessianTube := p.data.hessianTube
    inverse := p.data.inverse
    tubeBox := p.data.tube }
  inputBox := p.initial.tangentBox
  outputBox := p.final.tangentBox
  tubeBox := p.data.tangentTube

theorem PackedStep.binding (p : PackedStep) : Binding p.decode p.tables.decode :=
  ⟨rfl, rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl⟩

def PackedStep.check (p : PackedStep) : Bool := FastConeStep.check p.decode p.tables.decode

theorem PackedStep.sound (p : PackedStep) (h : p.check = true) : p.decode.check = true :=
  FastConeStep.sound p.decode p.tables.decode p.binding h

/-- State linking is retained even if a reader deduplicates identical states.
Neither a shared table id nor a hash substitutes for this equality. -/
def traceCheck (initial : QuadraticTangentState) : List PackedStep → Bool
  | [] => true
  | p :: ps => decide (initial = p.initial) && (p.check && traceCheck p.final ps)

theorem trace_sound (initial : QuadraticTangentState) (ps : List PackedStep)
    (h : traceCheck initial ps = true) :
    QuadraticTangentTrace.check initial (ps.map PackedStep.decode) = true := by
  induction ps generalizing initial with
  | nil => rfl
  | cons p ps ih =>
    change (decide (initial = p.initial) && (p.check && traceCheck p.final ps)) = true at h
    simp only [Bool.and_eq_true] at h
    rcases h with ⟨he, hp, ht⟩
    exact QuadraticTangentTrace.check_cons_of_parts _ _ _
      (of_decide_eq_true he) (p.sound hp) (ih p.final ht)


end ABCFlow.FastConeStep
