/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-402793034749 : ℚ) / 1152921504606846976, (402793035617 : ℚ) / 1152921504606846976⟩, ⟨(-504042268047 : ℚ) / 1152921504606846976, (252021134023 : ℚ) / 576460752303423488⟩, ⟨(-91402077855 : ℚ) / 288230376151711744, (365608311439 : ℚ) / 1152921504606846976⟩], ![⟨(-1528900382657 : ℚ) / 576460752303423488, (191112547829 : ℚ) / 72057594037927936⟩, ⟨(-3525987625283 : ℚ) / 1152921504606846976, (3525987625297 : ℚ) / 1152921504606846976⟩, ⟨(-2490771355981 : ℚ) / 1152921504606846976, (1245385677993 : ℚ) / 576460752303423488⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state113, box113⟩

end ABCFlow.Leg2Tangent.Q2
