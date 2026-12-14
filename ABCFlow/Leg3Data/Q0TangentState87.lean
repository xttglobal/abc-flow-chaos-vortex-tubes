/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-224150107597 : ℚ) / 1152921504606846976, (224150107159 : ℚ) / 1152921504606846976⟩, ⟨(-15502004387 : ℚ) / 288230376151711744, (31004008765 : ℚ) / 576460752303423488⟩, ⟨(-2630068879 : ℚ) / 72057594037927936, (42081102077 : ℚ) / 1152921504606846976⟩], ![⟨(-1050706994073 : ℚ) / 576460752303423488, (2101413989713 : ℚ) / 1152921504606846976⟩, ⟨(-553523900313 : ℚ) / 1152921504606846976, (553523900315 : ℚ) / 1152921504606846976⟩, ⟨(-375227849683 : ℚ) / 1152921504606846976, (187613924841 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state87, box87⟩

end ABCFlow.Leg3Tangent.Q0
