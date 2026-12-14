/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-126836509421 : ℚ) / 1152921504606846976, (126836509493 : ℚ) / 1152921504606846976⟩, ⟨(-27783278651 : ℚ) / 576460752303423488, (6945819663 : ℚ) / 144115188075855872⟩, ⟨(-19017148263 : ℚ) / 288230376151711744, (38034296527 : ℚ) / 576460752303423488⟩], ![⟨(-483420759443 : ℚ) / 576460752303423488, (966841519373 : ℚ) / 1152921504606846976⟩, ⟨(-201159680483 : ℚ) / 576460752303423488, (201159680477 : ℚ) / 576460752303423488⟩, ⟨(-8589309497 : ℚ) / 18014398509481984, (549715807827 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state81, box81⟩

end ABCFlow.Leg8Tangent.Q1
