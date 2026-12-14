/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-309035 : ℚ) / 1152921504606846976, (309031 : ℚ) / 1152921504606846976⟩, ⟨(-216467 : ℚ) / 1152921504606846976, (216469 : ℚ) / 1152921504606846976⟩, ⟨(-23129 : ℚ) / 288230376151711744, (23129 : ℚ) / 288230376151711744⟩], ![⟨(-41897079 : ℚ) / 576460752303423488, (83794161 : ℚ) / 1152921504606846976⟩, ⟨(-58814443 : ℚ) / 1152921504606846976, (29407219 : ℚ) / 576460752303423488⟩, ⟨(-25145635 : ℚ) / 1152921504606846976, (25145633 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state15, box15⟩

end ABCFlow.Leg3Tangent.Q3
