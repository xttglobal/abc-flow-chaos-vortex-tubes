/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-71195 : ℚ) / 288230376151711744, (142389 : ℚ) / 576460752303423488⟩, ⟨(-49623 : ℚ) / 288230376151711744, (198495 : ℚ) / 1152921504606846976⟩, ⟨(-12553 : ℚ) / 144115188075855872, (50211 : ℚ) / 576460752303423488⟩], ![⟨(-71904599 : ℚ) / 1152921504606846976, (71904597 : ℚ) / 1152921504606846976⟩, ⟨(-25126055 : ℚ) / 576460752303423488, (50252107 : ℚ) / 1152921504606846976⟩, ⟨(-25476979 : ℚ) / 1152921504606846976, (12738491 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state14, box14⟩

end ABCFlow.Leg2Tangent.Q3
