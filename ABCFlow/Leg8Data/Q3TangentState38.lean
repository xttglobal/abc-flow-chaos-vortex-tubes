/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-16524327 : ℚ) / 576460752303423488, (16524335 : ℚ) / 576460752303423488⟩, ⟨(-10790011 : ℚ) / 1152921504606846976, (10790025 : ℚ) / 1152921504606846976⟩, ⟨(-5026705 : ℚ) / 1152921504606846976, (5026705 : ℚ) / 1152921504606846976⟩], ![⟨(-4592840237 : ℚ) / 1152921504606846976, (4592840267 : ℚ) / 1152921504606846976⟩, ⟨(-1106240001 : ℚ) / 1152921504606846976, (1106240009 : ℚ) / 1152921504606846976⟩, ⟨(-157245089 : ℚ) / 576460752303423488, (314490177 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state38, box38⟩

end ABCFlow.Leg8Tangent.Q3
