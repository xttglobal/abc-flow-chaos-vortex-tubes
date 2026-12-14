/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-29108761 : ℚ) / 576460752303423488, (58217519 : ℚ) / 1152921504606846976⟩, ⟨(-24651437 : ℚ) / 576460752303423488, (49302873 : ℚ) / 1152921504606846976⟩, ⟨(-16274681 : ℚ) / 576460752303423488, (32549361 : ℚ) / 1152921504606846976⟩], ![⟨(-1538854769 : ℚ) / 1152921504606846976, (1538854743 : ℚ) / 1152921504606846976⟩, ⟨(-1402137029 : ℚ) / 1152921504606846976, (350534253 : ℚ) / 288230376151711744⟩, ⟨(-490957659 : ℚ) / 576460752303423488, (490957657 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state35, box35⟩

end ABCFlow.Leg6Tangent.Q0
