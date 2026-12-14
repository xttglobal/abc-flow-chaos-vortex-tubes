/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-7336845439 : ℚ) / 1152921504606846976, (1834211191 : ℚ) / 288230376151711744⟩, ⟨(-986177661 : ℚ) / 288230376151711744, (1972355321 : ℚ) / 576460752303423488⟩, ⟨(-1149288781 : ℚ) / 288230376151711744, (2298577561 : ℚ) / 576460752303423488⟩], ![⟨(-92651926565 : ℚ) / 576460752303423488, (185303856989 : ℚ) / 1152921504606846976⟩, ⟨(-33354027193 : ℚ) / 1152921504606846976, (33354027199 : ℚ) / 1152921504606846976⟩, ⟨(-38201056689 : ℚ) / 1152921504606846976, (38201056689 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state61, box61⟩

end ABCFlow.Leg8Tangent.Q0
