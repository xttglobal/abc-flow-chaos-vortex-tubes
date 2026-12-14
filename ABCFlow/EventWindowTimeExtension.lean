/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalEventAcceleration

/-! Exact signed-time extension of an accepted event enclosure. Physical
positions use the global speed bound; field values use local acceleration.
The entire prescribed closed interval is retained, including post-return time. -/
set_option autoImplicit false
namespace ABCFlow.EventWindowTimeExtension
open Set

structure Certificate where
  first : ℚ
  last : ℚ
  radius : ℚ
  sinBox : JetChecker.Box
  cosBox : JetChecker.Box
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool
  order : ℕ

def expanded (c : EventWindowCertificate) (v : Certificate) : JetChecker.Box :=
  fun i => (c.tubeBox i).pad (2*v.radius)

def speedBox (c : EventWindowCertificate) (v : Certificate) : RationalInterval :=
  (c.fieldBox 2).add ((LocalEventAcceleration.accelerationBox v.sinBox v.cosBox 2).mul
    ⟨v.first-c.left,v.last-c.left⟩)

def Valid (c : EventWindowCertificate) (v : Certificate) (lower : ℚ) : Prop :=
  v.first ≤ c.left ∧ c.left ≤ v.last ∧ 0 ≤ v.radius ∧
  c.left-v.first ≤ v.radius ∧ v.last-c.left ≤ v.radius ∧
  (∀ i, (TrigInterval.reducedSin v.order (expanded c v i) (v.winding i) (v.reflect i)).Included
    (v.sinBox i)) ∧
  (∀ i, (TrigInterval.reducedCos v.order (expanded c v i) (v.winding i) (v.reflect i)).Included
    (v.cosBox i)) ∧ lower ≤ (speedBox c v).lo

instance (c : EventWindowCertificate) (v : Certificate) (lower : ℚ) :
    Decidable (Valid c v lower) := by unfold Valid; infer_instance

def check (c : EventWindowCertificate) (v : Certificate) (lower : ℚ) : Bool :=
  decide (Valid c v lower)

theorem time_bound {c : EventWindowCertificate} {v : Certificate} {lower : ℚ}
    (hv : Valid c v lower) {t : ℝ} (ht : t ∈ Icc (v.first:ℝ) v.last) :
    |t-(c.left:ℝ)| ≤ (v.radius:ℝ) := by
  have h1 : (c.left:ℝ)-v.first ≤ v.radius := by exact_mod_cast hv.2.2.2.1
  have h2 : (v.last:ℝ)-c.left ≤ v.radius := by exact_mod_cast hv.2.2.2.2.1
  exact abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩

theorem speed_mem {c : EventWindowCertificate} {v : Certificate} {lower : ℚ}
    (hv : Valid c v lower) {x : Space}
    (hP : ∀ i, coverFlow (c.left:ℝ) x i ∈ c.tubeBox i)
    (hJ : field (coverFlow (c.left:ℝ) x) 2 ∈ c.fieldBox 2)
    {t : ℝ} (ht : t ∈ Icc (v.first:ℝ) v.last) :
    field (coverFlow t x) 2 ∈ speedBox c v := by
  have hs : (c.left:ℝ) ∈ Icc (v.first:ℝ) v.last :=
    ⟨by exact_mod_cast hv.1,by exact_mod_cast hv.2.1⟩
  have hA : ∀ r ∈ Icc (v.first:ℝ) v.last,
      jacobian (coverFlow r x) (field (coverFlow r x)) 2 ∈
        LocalEventAcceleration.accelerationBox v.sinBox v.cosBox 2 := by
    intro r hr
    have hpad := LocalEventAcceleration.local_position_mem hP (time_bound hv hr)
    apply LocalEventAcceleration.acceleration_mem
    · intro i
      exact RationalInterval.mem_of_included (hv.2.2.2.2.2.1 i)
        (TrigInterval.reducedSin_mem v.order (hpad i) (v.winding i) (v.reflect i))
    · intro i
      exact RationalInterval.mem_of_included (hv.2.2.2.2.2.2.1 i)
        (TrigInterval.reducedCos_mem v.order (hpad i) (v.winding i) (v.reflect i))
  have hd (r : ℝ) : HasDerivAt (fun r => field (coverFlow r x) 2)
      (jacobian (coverFlow r x) (field (coverFlow r x)) 2) r := by
    have hh := ((field_hasFDerivAt _).comp_hasDerivAt r (coverFlow_hasDerivAt x r))
    exact (hasDerivAt_pi.mp hh) 2
  apply RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun r _ => (hd r).hasDerivWithinAt) hs ht hJ hA
  change ((v.first-c.left:ℚ):ℝ) ≤ t-c.left ∧ t-c.left ≤ ((v.last-c.left:ℚ):ℝ)
  push_cast
  exact ⟨sub_le_sub_right ht.1 _,sub_le_sub_right ht.2 _⟩

theorem speed_lower {c : EventWindowCertificate} {v : Certificate} {lower : ℚ}
    (hc : c.check = true) (hv : check c v lower = true)
    {D : Set Space} (hD : c.Encloses D) {x : Space} (hx : x ∈ D)
    {t : ℝ} (ht : t ∈ Icc (v.first:ℝ) v.last) :
    (lower:ℝ) ≤ field (coverFlow t x) 2 := by
  have hv' : Valid c v lower := of_decide_eq_true hv
  have hP := hD.tube x hx (c.left:ℝ)
    ⟨le_rfl,by exact_mod_cast (EventWindowCertificate.valid_of_check hc).2.1⟩
  have hh := speed_mem hv' hP (c.field_mem hc hP 2) ht
  have hl : (lower:ℝ) ≤ (speedBox c v).lo := by exact_mod_cast hv'.2.2.2.2.2.2.2
  exact hl.trans hh.1

end ABCFlow.EventWindowTimeExtension
