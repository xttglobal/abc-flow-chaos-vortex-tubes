/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-547877147139 : ℚ) / 576460752303423488, (273938573439 : ℚ) / 288230376151711744⟩, ⟨(-769389892683 : ℚ) / 1152921504606846976, (769389892695 : ℚ) / 1152921504606846976⟩, ⟨(-320270592397 : ℚ) / 1152921504606846976, (320270592411 : ℚ) / 1152921504606846976⟩], ![⟨(-7821186838727 : ℚ) / 1152921504606846976, (3910593419193 : ℚ) / 576460752303423488⟩, ⟨(-2660718429689 : ℚ) / 576460752303423488, (5321436859369 : ℚ) / 1152921504606846976⟩, ⟨(-2176149900551 : ℚ) / 1152921504606846976, (1088074950277 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state117, box117⟩

end ABCFlow.Leg2Tangent.Q1
