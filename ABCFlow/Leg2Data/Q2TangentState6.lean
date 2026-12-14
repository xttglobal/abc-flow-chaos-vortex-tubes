/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-46201 : ℚ) / 1152921504606846976, (23099 : ℚ) / 576460752303423488⟩, ⟨(-36257 : ℚ) / 1152921504606846976, (36257 : ℚ) / 1152921504606846976⟩, ⟨(-19521 : ℚ) / 576460752303423488, (39043 : ℚ) / 1152921504606846976⟩], ![⟨(-11369265 : ℚ) / 1152921504606846976, (5684633 : ℚ) / 576460752303423488⟩, ⟨(-4486953 : ℚ) / 576460752303423488, (8973905 : ℚ) / 1152921504606846976⟩, ⟨(-9675561 : ℚ) / 1152921504606846976, (4837781 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state6, box6⟩

end ABCFlow.Leg2Tangent.Q2
