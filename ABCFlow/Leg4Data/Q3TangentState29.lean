/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-773559 : ℚ) / 288230376151711744, (773555 : ℚ) / 288230376151711744⟩, ⟨(-2196213 : ℚ) / 1152921504606846976, (137261 : ℚ) / 72057594037927936⟩, ⟨(-255181 : ℚ) / 576460752303423488, (255181 : ℚ) / 576460752303423488⟩], ![⟨(-390798761 : ℚ) / 576460752303423488, (781597541 : ℚ) / 1152921504606846976⟩, ⟨(-267006461 : ℚ) / 576460752303423488, (267006465 : ℚ) / 576460752303423488⟩, ⟨(-97108245 : ℚ) / 1152921504606846976, (97108245 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state29, box29⟩

end ABCFlow.Leg4Tangent.Q3
