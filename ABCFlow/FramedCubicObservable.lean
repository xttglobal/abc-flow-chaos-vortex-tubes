/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FramedHigherJetStep

/-! Transport a scalar cubic observable through retained frames. The incoming
observable is subtracted before interval enclosure, preserving correlations
across every step. Rounded backward covectors are arbitrary rational data;
their entire transfer defect is retained. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.FramedCubicObservable
open TimeTaylor

def weightedRow (r : RationalVector) (F : Fin 3 → RationalVector) : RationalVector :=
  fun k => ∑ i, r i * F i k

theorem weightedRow_apply (r : RationalVector) (F : Fin 3 → RationalVector) (v : Space) :
    rationalRow (weightedRow r F) v = ∑ i, (r i : ℝ) * rationalRow (F i) v := by
  simp only [rationalRow_apply, weightedRow, Fin.sum_univ_three, Rat.cast_add, Rat.cast_mul]
  ring

theorem row_vector (a b : RationalVector) :
    rationalRow a (rationalVector b) = ((∑ i, a i * b i : ℚ) : ℝ) := by
  simp [rationalRow_apply, rationalVector]

def defect {m : ℕ} (c : FramedJetContext m) (r b : RationalVector) (j : Fin 3) :
    RationalInterval :=
  (FrameJetLinearCarry.linearBox (fun i => RationalInterval.point (r i))
    (fun i => c.transfer i j)).add
      (RationalInterval.point (-∑ k, b k * c.step.input.remainderFrame j k))

theorem center_defect_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (r b : RationalVector) (j : Fin 3) :
    rationalRow (weightedRow r c.step.inverse)
      (flowDerivative (c.step.position.time : ℝ) (rationalVector c.step.input.center)
        (rationalVector (c.step.input.remainderFrame j))) -
      rationalRow b (rationalVector (c.step.input.remainderFrame j)) ∈ defect c r b j := by
  rw [weightedRow_apply, row_vector]
  have h := RationalInterval.sum_mem Finset.univ _ _ (fun i _ =>
    RationalInterval.mul_mem (RationalInterval.mem_point (r i)) (c.center_bounds hc i j))
  have hn := RationalInterval.mem_point (-∑ k, b k * c.step.input.remainderFrame j k)
  simpa only [defect, FrameJetLinearCarry.linearBox, Rat.cast_neg, sub_eq_add_neg] using
    RationalInterval.add_mem h hn

theorem linear_defect_mem (t : ℝ) (x : Space) (a b : RationalVector)
    (B : Fin 3 → RationalVector) {Q D : JetChecker.Box} {q : Space}
    (hq : FrameMem B Q q)
    (hD : ∀ j, rationalRow a (flowDerivative t x (rationalVector (B j))) -
      rationalRow b (rationalVector (B j)) ∈ D j) :
    rationalRow a (flowDerivative t x q) - rationalRow b q ∈
      FrameJetLinearCarry.linearBox Q D := by
  obtain ⟨ζ,hζ,rfl⟩ := hq
  exact FrameJetLinearCarry.linear_mem
    (((rationalRow a).comp (flowDerivative t x)) - rationalRow b) B hζ hD

def candidate {m : ℕ} (c : FramedJetContext m) (f : FrameCubicForcing)
    (Q : JetChecker.Box) (r b : RationalVector) : RationalInterval :=
  ((f.projected (weightedRow r c.step.inverse)).add
    (FrameJetLinearCarry.linearBox Q (defect c r b))).pad
      (rowMagnitude (weightedRow r c.step.inverse) *
        RationalTransportedSpatialError.thirdRadius
          (RationalInterval.point c.step.position.time) c.step.affine.inputOffset
          (c.world f.uBox) (c.world f.vBox) (c.world f.wBox)
          (c.world f.huvBox) (c.world f.huwBox) (c.world f.hvwBox) (c.world Q))

theorem center_mem {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameCubicForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    (r b : RationalVector) {Q : JetChecker.Box} {u v w huv huw hvw q : Space}
    (hu : FrameMem c.step.input.remainderFrame f.uBox u)
    (hv : FrameMem c.step.input.remainderFrame f.vBox v)
    (hw : FrameMem c.step.input.remainderFrame f.wBox w)
    (hhuv : FrameMem c.step.input.remainderFrame f.huvBox huv)
    (hhuw : FrameMem c.step.input.remainderFrame f.huwBox huw)
    (hhvw : FrameMem c.step.input.remainderFrame f.hvwBox hvw)
    (hq : FrameMem c.step.input.remainderFrame Q q) :
    rationalRow (weightedRow r c.step.inverse)
      (transportedThirdImage (c.step.position.time : ℝ) (rationalVector c.step.input.center)
        u v w huv huw hvw q) - rationalRow b q ∈
      (f.projected (weightedRow r c.step.inverse)).add
        (FrameJetLinearCarry.linearBox Q (defect c r b)) := by
  have hp : f.basis.position.check = true := by rw [hfb,c.position_eq]; exact hc.1.1
  have hb : f.basis.Valid := by rw [hfb]; exact hc.2.1
  have hx : ∀ j, rationalVector c.step.input.center j ∈ f.basis.position.initialBox j := by
    rw [hfb]; exact c.center_mem hc
  have hfr : f.basis.frame = c.step.input.remainderFrame := by rw [hfb,c.frame_eq]
  have hforce := f.projected_mem hp hb hf _ hx (hfr ▸ hu) (hfr ▸ hv) (hfr ▸ hw)
    (hfr ▸ hhuv) (hfr ▸ hhuw) (hfr ▸ hhvw) (weightedRow r c.step.inverse)
  rw [hfb,c.position_eq] at hforce
  have hcarry := linear_defect_mem (c.step.position.time : ℝ) _
    (weightedRow r c.step.inverse) b c.step.input.remainderFrame hq
    (center_defect_mem c hc r b)
  rw [FrameJetLinearCarry.third_image_split, map_add]
  simpa only [add_sub_assoc] using RationalInterval.add_mem hforce hcarry

/-- The full source displacement is included. This is an actual third spatial
derivative transport theorem, uniform in the source point and incoming jets. -/
theorem sound {m : ℕ} (c : FramedJetContext m) (hc : c.Accepted)
    (f : FrameCubicForcing) (hfb : f.basis = c.basis) (hf : f.Valid)
    (r b : RationalVector) {Q : JetChecker.Box} {ξ : Fin m → ℝ}
    {y u v w huv huw hvw q : Space} (hy : c.step.input.MemAt ξ y)
    (hu : FrameMem c.step.input.remainderFrame f.uBox u)
    (hv : FrameMem c.step.input.remainderFrame f.vBox v)
    (hw : FrameMem c.step.input.remainderFrame f.wBox w)
    (hhuv : FrameMem c.step.input.remainderFrame f.huvBox huv)
    (hhuw : FrameMem c.step.input.remainderFrame f.huwBox huw)
    (hhvw : FrameMem c.step.input.remainderFrame f.hvwBox hvw)
    (hq : FrameMem c.step.input.remainderFrame Q q) :
    rationalRow (weightedRow r c.step.inverse)
      (transportedThirdImage (c.step.position.time : ℝ) y u v w huv huw hvw q) -
      rationalRow b q ∈ candidate c f Q r b := by
  apply RationalInterval.pad_mem (center_mem c hc f hfb hf r b hu hv hw hhuv hhuw hhvw hq)
  let a := weightedRow r c.step.inverse
  have ha : 0 ≤ (rowMagnitude a : ℝ) := by exact_mod_cast rowMagnitude_nonneg a
  have he := transportedThirdImage_projected_spatial_error a
    (rationalVector c.step.input.center) (y-rationalVector c.step.input.center)
    u v w huv huw hvw q
    (RationalTransportedSpatialError.majorants_le (c.time_lt hc)
      (RationalInterval.mem_point c.step.position.time)).1
  have hr := RationalTransportedSpatialError.third_radius_le (c.time_lt hc)
    (RationalInterval.mem_point c.step.position.time) (c.offset_mem hy)
    hu.world_mem hv.world_mem hw.world_mem hhuv.world_mem hhuw.world_mem
    hhvw.world_mem hq.world_mem
  have hy' : rationalVector c.step.input.center + (y-rationalVector c.step.input.center) = y := by abel
  rw [hy'] at he
  have he' := he.trans (mul_le_mul_of_nonneg_left hr ha)
  simpa only [sub_sub_sub_cancel_right, Rat.cast_mul, a, FramedJetContext.world] using! he'

/-- Finite telescoping of changing observables; no independent reboxing of
the transported cubic vector is performed between successive steps. -/
theorem telescope (x : ℕ → ℝ) (E : ℕ → RationalInterval) (n : ℕ)
    (h : ∀ k < n, x (k+1)-x k ∈ E k) :
    x n - x 0 ∈ RationalInterval.sum (Finset.range n) E := by
  have hsum := RationalInterval.sum_mem (Finset.range n) E (fun k => x (k+1)-x k)
    (fun k hk => h k (Finset.mem_range.mp hk))
  simpa only [Finset.sum_range_sub] using hsum

end ABCFlow.FramedCubicObservable
