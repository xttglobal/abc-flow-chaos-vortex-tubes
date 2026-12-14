/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-274889198351 : ℚ) / 288230376151711744, (549778397101 : ℚ) / 576460752303423488⟩, ⟨(-6035159619 : ℚ) / 9007199254740992, (193125107811 : ℚ) / 288230376151711744⟩, ⟨(-161076175245 : ℚ) / 576460752303423488, (161076175253 : ℚ) / 576460752303423488⟩], ![⟨(-7860844266113 : ℚ) / 1152921504606846976, (7860844266049 : ℚ) / 1152921504606846976⟩, ⟨(-2675862898977 : ℚ) / 576460752303423488, (1337931449493 : ℚ) / 288230376151711744⟩, ⟨(-2192627978993 : ℚ) / 1152921504606846976, (2192627978995 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state117, box117⟩

end ABCFlow.Leg2Tangent.Q2
