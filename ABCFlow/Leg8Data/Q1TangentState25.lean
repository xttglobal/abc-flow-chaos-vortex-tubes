/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1809645 : ℚ) / 1152921504606846976, (113103 : ℚ) / 72057594037927936⟩, ⟨(-715263 : ℚ) / 576460752303423488, (1430525 : ℚ) / 1152921504606846976⟩, ⟨(-277205 : ℚ) / 1152921504606846976, (138603 : ℚ) / 576460752303423488⟩], ![⟨(-378043191 : ℚ) / 1152921504606846976, (378043197 : ℚ) / 1152921504606846976⟩, ⟨(-74416887 : ℚ) / 288230376151711744, (297667553 : ℚ) / 1152921504606846976⟩, ⟨(-25750933 : ℚ) / 576460752303423488, (51501865 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state25, box25⟩

end ABCFlow.Leg8Tangent.Q1
