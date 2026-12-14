/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedVariationalTaylor

/-! A closed two-direction representation of actual flow jets through order three.
The seven higher vectors are ordered directional derivatives, with no factorial
normalization. This is the semantic representation, not an interval certificate.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow

@[ext] structure SourceJet3 where
  u : Space
  v : Space
  h00 : Space
  h01 : Space
  h11 : Space
  k000 : Space
  k001 : Space
  k011 : Space
  k111 : Space

namespace SourceJet3
open TimeTaylor

def initial (a b : Space) : SourceJet3 :=
  ⟨a, b, 0, 0, 0, 0, 0, 0, 0⟩

def actual (t : ℝ) (x a b : Space) : SourceJet3 :=
  ⟨flowDerivative t x a, flowDerivative t x b,
   flowHessian t x a a, flowHessian t x a b, flowHessian t x b b,
   flowThirdDerivative t x a a a, flowThirdDerivative t x a a b,
   flowThirdDerivative t x a b b, flowThirdDerivative t x b b b⟩

def advance (s : ℝ) (x : Space) (j : SourceJet3) : SourceJet3 :=
  ⟨flowDerivative s x j.u, flowDerivative s x j.v,
   transportedSecondImage s x j.u j.u j.h00,
   transportedSecondImage s x j.u j.v j.h01,
   transportedSecondImage s x j.v j.v j.h11,
   transportedThirdImage s x j.u j.u j.u j.h00 j.h00 j.h00 j.k000,
   transportedThirdImage s x j.u j.u j.v j.h00 j.h01 j.h01 j.k001,
   transportedThirdImage s x j.u j.v j.v j.h01 j.h01 j.h11 j.k011,
   transportedThirdImage s x j.v j.v j.v j.h11 j.h11 j.h11 j.k111⟩

@[simp] theorem actual_zero (x a b : Space) : actual 0 x a b = initial a b := by
  apply SourceJet3.ext <;> simp [actual, initial]

@[simp] theorem advance_zero (x : Space) (j : SourceJet3) : advance 0 x j = j := by
  apply SourceJet3.ext <;> simp [advance]

/-- All seven higher vectors close under composition using only the stored
two first variations and three paired Hessians. No permutation of D3 is used. -/
theorem advance_actual (s t : ℝ) (x a b : Space) :
    advance s (coverFlow t x) (actual t x a b) = actual (s+t) x a b := by
  apply SourceJet3.ext <;>
    simp only [advance, actual, transportedSecondImage_flow, transportedThirdImage_flow,
      flowDerivative_add, ContinuousLinearMap.comp_apply]

def elapsed : List ℝ → ℝ
  | [] => 0
  | s :: ss => elapsed ss + s

def run : List ℝ → Space → SourceJet3 → Space × SourceJet3
  | [], x, j => (x, j)
  | s :: ss, x, j => run ss (coverFlow s x) (advance s x j)

/-- Every step uses the actual point at that time; this theorem supplies no
enclosure of those points or of any interval jet data. -/
theorem run_actual (ss : List ℝ) (t : ℝ) (x a b : Space) :
    run ss (coverFlow t x) (actual t x a b) =
      (coverFlow (elapsed ss+t) x, actual (elapsed ss+t) x a b) := by
  induction ss generalizing t with
  | nil => simp [run, elapsed]
  | cons s ss ih =>
    rw [run, advance_actual, ← Flow.map_add]
    simpa only [elapsed, add_assoc] using ih (s+t)

theorem run_initial (ss : List ℝ) (x a b : Space) :
    run ss x (initial a b) = (coverFlow (elapsed ss) x, actual (elapsed ss) x a b) := by
  simpa using run_actual ss 0 x a b

end SourceJet3
end ABCFlow

