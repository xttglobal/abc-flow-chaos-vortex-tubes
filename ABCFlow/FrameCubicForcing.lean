/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FrameQuadraticForcing

/-! A finite cubic forcing certificate using three shared pure pair tables.
Each lower pair is augmented with the incoming-H first coefficient before
entering the cubic recurrence. Only the incoming cubic vector is set to zero;
all three mixed Hessian contributions remain. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open TimeJets TimeTaylor

namespace FrameQuadraticForcing

def transportedSin (c : FrameQuadraticForcing) (Z : JetChecker.Box) : JetChecker.Table :=
  fun n i => (c.sinTable n i).add (c.basis.sinTable Z n i)
def transportedCos (c : FrameQuadraticForcing) (Z : JetChecker.Box) : JetChecker.Table :=
  fun n i => (c.cosTable n i).add (c.basis.cosTable Z n i)

theorem transported_jets_mem (c : FrameQuadraticForcing) (hp : c.basis.position.check = true)
    (hb : c.basis.Valid) (hc : c.Valid) (x : Space)
    (hx : ∀ i, x i ∈ c.basis.position.initialBox i)
    {u v h : Space} {Z : JetChecker.Box}
    (hu : FrameMem c.basis.frame c.leftBox u) (hv : FrameMem c.basis.frame c.rightBox v)
    (hh : FrameMem c.basis.frame Z h) :
    ∀ n ≤ c.order, ∀ i,
      sinTransportedSecond n x u v h i ∈ c.transportedSin Z n i ∧
        cosTransportedSecond n x u v h i ∈ c.transportedCos Z n i := by
  obtain ⟨ζ, hζ, rfl⟩ := hu
  obtain ⟨η, hη, rfl⟩ := hv
  obtain ⟨θ, hθ, rfl⟩ := hh
  intro n hn i
  have hpure := c.jets_mem hp hb hc x hx hζ hη n hn i
  have hfirst := c.basis.coefficients_mem hp hb x hx hθ n (fun j => hn.trans (hc.2.1 j)) i
  exact ⟨RationalInterval.add_mem hpure.1 hfirst.1,
    RationalInterval.add_mem hpure.2 hfirst.2⟩

end FrameQuadraticForcing

/-- Numerical pair data attach to a supplied common basis and boxes. This
construction makes lower-table bindings definitional rather than assumed. -/
structure FramePairData where
  order : ℕ
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

def FramePairData.on (d : FramePairData) (b : FrameJetBasis) (U V : JetChecker.Box) :
    FrameQuadraticForcing := ⟨b, U, V, d.order, d.sinTable, d.cosTable⟩

structure FrameCubicForcing where
  basis : FrameJetBasis
  uBox : JetChecker.Box
  vBox : JetChecker.Box
  wBox : JetChecker.Box
  huvBox : JetChecker.Box
  huwBox : JetChecker.Box
  hvwBox : JetChecker.Box
  ab : FramePairData
  ac : FramePairData
  bc : FramePairData
  order : ℕ
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

namespace FrameCubicForcing
open JetChecker

def pairAB (c : FrameCubicForcing) := c.ab.on c.basis c.uBox c.vBox
def pairAC (c : FrameCubicForcing) := c.ac.on c.basis c.uBox c.wBox
def pairBC (c : FrameCubicForcing) := c.bc.on c.basis c.vBox c.wBox
def world (c : FrameCubicForcing) (Z : Box) : Box := frameBox c.basis.frame Z

def tables (c : FrameCubicForcing) : ThirdVariationalChecker.Tables where
  S := c.basis.position.sinTable
  C := c.basis.position.cosTable
  AS := c.basis.sinTable c.uBox
  AC := c.basis.cosTable c.uBox
  BS := c.basis.sinTable c.vBox
  BC := c.basis.cosTable c.vBox
  CS := c.basis.sinTable c.wBox
  CC := c.basis.cosTable c.wBox
  ABS := c.pairAB.transportedSin c.huvBox
  ABC := c.pairAB.transportedCos c.huvBox
  ACS := c.pairAC.transportedSin c.huwBox
  ACC := c.pairAC.transportedCos c.huwBox
  BCS := c.pairBC.transportedSin c.hvwBox
  BCC := c.pairBC.transportedCos c.hvwBox
  TS := c.sinTable
  TC := c.cosTable

def mixedBox (c : FrameCubicForcing) (i : Fin 3) : Interval :=
  (((c.world c.huvBox i).mul (c.world c.wBox i)).add
    ((c.world c.huwBox i).mul (c.world c.vBox i))).add
    ((c.world c.hvwBox i).mul (c.world c.uBox i))

def Valid (c : FrameCubicForcing) : Prop :=
  c.pairAB.Valid ∧ c.pairAC.Valid ∧ c.pairBC.Valid ∧
    c.order ≤ c.ab.order ∧ c.order ≤ c.ac.order ∧ c.order ≤ c.bc.order ∧
    ThirdVariationalChecker.Valid c.order c.tables ∧
    ∀ i : Fin 3,
      ((((((c.basis.position.cosTable 0 i).neg).mul (c.world c.uBox i)).mul
        (c.world c.vBox i)).mul (c.world c.wBox i)).add
        (((c.basis.position.sinTable 0 i).mul (c.mixedBox i)).neg)).Included (c.sinTable 0 i) ∧
      (((((c.basis.position.sinTable 0 i).mul (c.world c.uBox i)).mul
        (c.world c.vBox i)).mul (c.world c.wBox i)).add
        (((c.basis.position.cosTable 0 i).mul (c.mixedBox i)).neg)).Included (c.cosTable 0 i)

instance (c : FrameCubicForcing) : Decidable c.Valid := by unfold Valid; infer_instance

theorem jets_mem (c : FrameCubicForcing) (hp : c.basis.position.check = true)
    (hb : c.basis.Valid) (hc : c.Valid) (x : Space)
    (hx : ∀ i, x i ∈ c.basis.position.initialBox i)
    {u v w huv huw hvw : Space}
    (hu : FrameMem c.basis.frame c.uBox u) (hv : FrameMem c.basis.frame c.vBox v)
    (hw : FrameMem c.basis.frame c.wBox w) (hhuv : FrameMem c.basis.frame c.huvBox huv)
    (hhuw : FrameMem c.basis.frame c.huwBox huw) (hhvw : FrameMem c.basis.frame c.hvwBox hvw) :
    ∀ n ≤ c.order, ∀ i,
      sinTransportedThird n x u v w huv huw hvw 0 i ∈ c.sinTable n i ∧
        cosTransportedThird n x u v w huv huw hvw 0 i ∈ c.cosTable n i := by
  obtain ⟨hab, hac, hbc, hoab, hoac, hobc, hrec, hinit⟩ := hc
  obtain ⟨hs, hcos⟩ := c.basis.position.input_enclosures hp x hx
  have hord : ∀ j, c.order ≤ (c.basis.columns j).order :=
    fun j => hoab.trans (hab.2.1 j)
  have hF (Z : Box) (d : Space) (hd : FrameMem c.basis.frame Z d)
      (n : ℕ) (hn : n ≤ c.order) (i : Fin 3) :
      sinVariation n x d i ∈ c.basis.sinTable Z n i ∧
        cosVariation n x d i ∈ c.basis.cosTable Z n i := by
    obtain ⟨ζ, hζ, rfl⟩ := hd
    exact c.basis.coefficients_mem hp hb x hx hζ n (fun j => hn.trans (hord j)) i
  have hm (i : Fin 3) : huv i*w i + huw i*v i + hvw i*u i ∈ c.mixedBox i :=
    RationalInterval.add_mem (RationalInterval.add_mem
      (RationalInterval.mul_mem (hhuv.world_mem i) (hw.world_mem i))
      (RationalInterval.mul_mem (hhuw.world_mem i) (hv.world_mem i)))
      (RationalInterval.mul_mem (hhvw.world_mem i) (hu.world_mem i))
  refine TransportedThirdVariationalChecker.variations_mem hrec x u v w huv huw hvw 0
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · intro n hn i
    exact c.basis.position_coefficients_mem hp x hx n ((hn.trans hoab).trans hab.1) i
  · exact hF c.uBox u hu
  · exact hF c.vBox v hv
  · exact hF c.wBox w hw
  · intro n hn i
    exact c.pairAB.transported_jets_mem hp hb hab x hx hu hv hhuv n (hn.trans hoab) i
  · intro n hn i
    exact c.pairAC.transported_jets_mem hp hb hac x hx hu hw hhuw n (hn.trans hoac) i
  · intro n hn i
    exact c.pairBC.transported_jets_mem hp hb hbc x hx hv hw hhvw n (hn.trans hobc) i
  · intro i
    have h := RationalInterval.mem_of_included (hinit i).1
      (RationalInterval.add_mem (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.neg_mem (hcos i))
          (hu.world_mem i)) (hv.world_mem i)) (hw.world_mem i))
        (RationalInterval.neg_mem (RationalInterval.mul_mem (hs i) (hm i))))
    simpa only [tables, Pi.zero_apply, mul_zero, add_zero, sub_eq_add_neg] using h
  · intro i
    have h := RationalInterval.mem_of_included (hinit i).2
      (RationalInterval.add_mem (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem (hs i)
          (hu.world_mem i)) (hv.world_mem i)) (hw.world_mem i))
        (RationalInterval.neg_mem (RationalInterval.mul_mem (hcos i) (hm i))))
    simpa only [tables, Pi.zero_apply, mul_zero, sub_zero, sub_eq_add_neg, neg_zero, add_zero] using h

def projected (c : FrameCubicForcing) (a : RationalVector) : Interval :=
  TransportedProjectedChecker.thirdStep (c.order+1) a
    (c.world c.uBox) (c.world c.vBox) (c.world c.wBox)
    (c.world c.huvBox) (c.world c.huwBox) (c.world c.hvwBox)
    (fun _ => RationalInterval.point 0) c.sinTable c.cosTable
    (RationalInterval.point c.basis.position.time)

theorem projected_mem (c : FrameCubicForcing) (hp : c.basis.position.check = true)
    (hb : c.basis.Valid) (hc : c.Valid) (x : Space)
    (hx : ∀ i, x i ∈ c.basis.position.initialBox i)
    {u v w huv huw hvw : Space}
    (hu : FrameMem c.basis.frame c.uBox u) (hv : FrameMem c.basis.frame c.vBox v)
    (hw : FrameMem c.basis.frame c.wBox w) (hhuv : FrameMem c.basis.frame c.huvBox huv)
    (hhuw : FrameMem c.basis.frame c.huwBox huw) (hhvw : FrameMem c.basis.frame c.hvwBox hvw)
    (a : RationalVector) :
    rationalRow a (transportedThirdImage (c.basis.position.time : ℝ) x u v w huv huw hvw 0) ∈
      c.projected a := by
  exact TransportedProjectedChecker.third_step_mem x u v w huv huw hvw 0 a
    (c.jets_mem hp hb hc x hx hu hv hw hhuv hhuw hhvw)
    hu.world_mem hv.world_mem hw.world_mem hhuv.world_mem hhuw.world_mem hhvw.world_mem
    (fun _ => by simpa only [Rat.cast_zero, Pi.zero_apply] using (RationalInterval.mem_point (0 : ℚ)))
    (n := c.order+1) le_rfl (c.basis.time_lt hb) (RationalInterval.mem_point c.basis.position.time)

end FrameCubicForcing
end ABCFlow

