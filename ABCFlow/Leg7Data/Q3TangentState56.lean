/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-2082213759 : ℚ) / 1152921504606846976, (2082213399 : ℚ) / 1152921504606846976⟩, ⟨(-747619027 : ℚ) / 1152921504606846976, (747619025 : ℚ) / 1152921504606846976⟩, ⟨(-305630935 : ℚ) / 576460752303423488, (611261871 : ℚ) / 1152921504606846976⟩], ![⟨(-410915819 : ℚ) / 4503599627370496, (26298612735 : ℚ) / 288230376151711744⟩, ⟨(-2207118195 : ℚ) / 288230376151711744, (8828472787 : ℚ) / 1152921504606846976⟩, ⟨(-3300148887 : ℚ) / 576460752303423488, (3300148887 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state56, box56⟩

end ABCFlow.Leg7Tangent.Q3
