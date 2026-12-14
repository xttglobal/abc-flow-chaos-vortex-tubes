/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-22497 : ℚ) / 576460752303423488, (44995 : ℚ) / 1152921504606846976⟩, ⟨(-35051 : ℚ) / 1152921504606846976, (17527 : ℚ) / 576460752303423488⟩, ⟨(-18453 : ℚ) / 576460752303423488, (36905 : ℚ) / 1152921504606846976⟩], ![⟨(-4803713 : ℚ) / 576460752303423488, (9607429 : ℚ) / 1152921504606846976⟩, ⟨(-117561 : ℚ) / 18014398509481984, (7523905 : ℚ) / 1152921504606846976⟩, ⟨(-1982449 : ℚ) / 288230376151711744, (3964897 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state5, box5⟩

end ABCFlow.Leg8Tangent.Q3
