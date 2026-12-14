/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-104576050985 : ℚ) / 1152921504606846976, (104576050747 : ℚ) / 1152921504606846976⟩, ⟨(-46613002877 : ℚ) / 1152921504606846976, (23306501437 : ℚ) / 576460752303423488⟩, ⟨(-72543384977 : ℚ) / 1152921504606846976, (18135846243 : ℚ) / 288230376151711744⟩], ![⟨(-799593772051 : ℚ) / 1152921504606846976, (799593773361 : ℚ) / 1152921504606846976⟩, ⟨(-337277266449 : ℚ) / 1152921504606846976, (168638633227 : ℚ) / 576460752303423488⟩, ⟨(-261817669507 : ℚ) / 576460752303423488, (523635339015 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state80, box80⟩

end ABCFlow.Leg8Tangent.Q0
