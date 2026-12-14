/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-238955129 : ℚ) / 1152921504606846976, (119477603 : ℚ) / 576460752303423488⟩, ⟨(-24952155 : ℚ) / 576460752303423488, (779755 : ℚ) / 18014398509481984⟩, ⟨(-20345767 : ℚ) / 576460752303423488, (40691533 : ℚ) / 1152921504606846976⟩], ![⟨(-21758258147 : ℚ) / 1152921504606846976, (21758258269 : ℚ) / 1152921504606846976⟩, ⟨(-817154937 : ℚ) / 576460752303423488, (1634309881 : ℚ) / 1152921504606846976⟩, ⟨(-848329179 : ℚ) / 1152921504606846976, (848329179 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state47, box47⟩

end ABCFlow.Leg8Tangent.Q3
