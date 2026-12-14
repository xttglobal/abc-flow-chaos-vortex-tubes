/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12924881 : ℚ) / 1152921504606846976, (3231221 : ℚ) / 288230376151711744⟩, ⟨(-3108513 : ℚ) / 576460752303423488, (6217021 : ℚ) / 1152921504606846976⟩, ⟨(-1043277 : ℚ) / 576460752303423488, (2086553 : ℚ) / 1152921504606846976⟩], ![⟨(-530932589 : ℚ) / 288230376151711744, (2123730381 : ℚ) / 1152921504606846976⟩, ⟨(-885484341 : ℚ) / 1152921504606846976, (442742175 : ℚ) / 576460752303423488⟩, ⟨(-198821945 : ℚ) / 1152921504606846976, (198821945 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state34, box34⟩

end ABCFlow.Leg8Tangent.Q1
