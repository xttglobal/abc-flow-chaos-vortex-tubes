/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-113133 : ℚ) / 144115188075855872, (905061 : ℚ) / 1152921504606846976⟩, ⟨(-733551 : ℚ) / 1152921504606846976, (366777 : ℚ) / 576460752303423488⟩, ⟨(-144419 : ℚ) / 1152921504606846976, (144419 : ℚ) / 1152921504606846976⟩], ![⟨(-27740519 : ℚ) / 144115188075855872, (221924147 : ℚ) / 1152921504606846976⟩, ⟨(-180058239 : ℚ) / 1152921504606846976, (90029117 : ℚ) / 576460752303423488⟩, ⟨(-16554425 : ℚ) / 576460752303423488, (33108851 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state22, box22⟩

end ABCFlow.Leg2Tangent.Q3
