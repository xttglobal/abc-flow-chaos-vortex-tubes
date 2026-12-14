/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-260076759713 : ℚ) / 1152921504606846976, (260076760487 : ℚ) / 1152921504606846976⟩, ⟨(-63352645243 : ℚ) / 1152921504606846976, (7919080657 : ℚ) / 144115188075855872⟩, ⟨(-40238176995 : ℚ) / 1152921504606846976, (40238176985 : ℚ) / 1152921504606846976⟩], ![⟨(-1221536953751 : ℚ) / 576460752303423488, (2443073905521 : ℚ) / 1152921504606846976⟩, ⟨(-283669521155 : ℚ) / 576460752303423488, (567339042327 : ℚ) / 1152921504606846976⟩, ⟨(-359845017923 : ℚ) / 1152921504606846976, (179922508951 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state88, box88⟩

end ABCFlow.Leg3Tangent.Q3
