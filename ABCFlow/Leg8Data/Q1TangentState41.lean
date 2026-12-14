/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-64251401 : ℚ) / 1152921504606846976, (32125707 : ℚ) / 576460752303423488⟩, ⟨(-8258531 : ℚ) / 576460752303423488, (8258529 : ℚ) / 576460752303423488⟩, ⟨(-605755 : ℚ) / 72057594037927936, (605755 : ℚ) / 72057594037927936⟩], ![⟨(-7811036353 : ℚ) / 1152921504606846976, (7811036433 : ℚ) / 1152921504606846976⟩, ⟨(-9620349 : ℚ) / 9007199254740992, (615702339 : ℚ) / 576460752303423488⟩, ⟨(-53174523 : ℚ) / 144115188075855872, (425396183 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state41, box41⟩

end ABCFlow.Leg8Tangent.Q1
