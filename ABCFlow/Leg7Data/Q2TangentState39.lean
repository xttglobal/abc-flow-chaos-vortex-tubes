/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-40465419 : ℚ) / 1152921504606846976, (40465549 : ℚ) / 1152921504606846976⟩, ⟨(-6679423 : ℚ) / 576460752303423488, (13358879 : ℚ) / 1152921504606846976⟩, ⟨(-6351769 : ℚ) / 1152921504606846976, (6351767 : ℚ) / 1152921504606846976⟩], ![⟨(-2838854465 : ℚ) / 576460752303423488, (5677709065 : ℚ) / 1152921504606846976⟩, ⟨(-687888927 : ℚ) / 576460752303423488, (687888941 : ℚ) / 576460752303423488⟩, ⟨(-203832945 : ℚ) / 576460752303423488, (203832945 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state39, box39⟩

end ABCFlow.Leg7Tangent.Q2
