/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonTrace

/-!
# Assemble accepted certificates from separate finite checks

These lemmas operate on arbitrary certificate data. Concrete proofs can
split finite conjunctions and quantifiers, check each resulting rational
inequality with the kernel, and assemble the same Boolean acceptance claim.
-/

set_option autoImplicit false

namespace ABCFlow

theorem FlowStepCertificate.check_of_parts (c : FlowStepCertificate)
    (ht : 0 ≤ c.time) (hj : JetChecker.Valid c.order c.sinTable c.cosTable)
    (hi : c.InputValid) (ho : c.OutputValid) (hu : c.TubeValid) : c.check = true := by
  simp only [FlowStepCertificate.check, JetChecker.check, Bool.and_eq_true]
  exact ⟨decide_eq_true ht, decide_eq_true hj, decide_eq_true hi, decide_eq_true ho, decide_eq_true hu⟩

theorem VariationalStepCertificate.check_of_parts (c : VariationalStepCertificate)
    (hp : c.position.check = true) (hv : c.Valid) : c.check = true := by
  rw [VariationalStepCertificate.check, Bool.and_eq_true]
  exact ⟨hp, decide_eq_true hv⟩

theorem AffineStepCertificate.check_of_parts {m : ℕ} (c : AffineStepCertificate m)
    (hp : c.position.check = true) (hv : c.Valid) : c.check = true := by
  rw [AffineStepCertificate.check, Bool.and_eq_true]
  exact ⟨hp, decide_eq_true hv⟩

theorem DoubletonStepCertificate.check_of_parts {m : ℕ} (c : DoubletonStepCertificate m)
    (ha : c.affine.check = true) (hv : c.Valid) : c.check = true := by
  rw [DoubletonStepCertificate.check, Bool.and_eq_true]
  exact ⟨ha, decide_eq_true hv⟩

theorem DoubletonTrace.check_cons_of_parts {m : ℕ} (initial : Doubleton m)
    (c : DoubletonStepCertificate m) (cs : List (DoubletonStepCertificate m))
    (he : initial = c.input) (hc : c.check = true) (ht : check c.output cs = true) :
    check initial (c :: cs) = true := by
  rw [check_cons, Bool.and_eq_true, Bool.and_eq_true]
  exact ⟨decide_eq_true he, hc, ht⟩

end ABCFlow
