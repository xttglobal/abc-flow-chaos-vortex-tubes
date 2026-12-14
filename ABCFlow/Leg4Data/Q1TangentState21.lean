/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-332037 : ℚ) / 576460752303423488, (664073 : ℚ) / 1152921504606846976⟩, ⟨(-539365 : ℚ) / 1152921504606846976, (539377 : ℚ) / 1152921504606846976⟩, ⟨(-110901 : ℚ) / 1152921504606846976, (55451 : ℚ) / 576460752303423488⟩], ![⟨(-93450093 : ℚ) / 576460752303423488, (186900183 : ℚ) / 1152921504606846976⟩, ⟨(-151965757 : ℚ) / 1152921504606846976, (151965743 : ℚ) / 1152921504606846976⟩, ⟨(-29545669 : ℚ) / 1152921504606846976, (29545667 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state21, box21⟩

end ABCFlow.Leg4Tangent.Q1
