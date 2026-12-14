/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-828594269 : ℚ) / 72057594037927936, (1657188559 : ℚ) / 144115188075855872⟩, ⟨(-12660570073 : ℚ) / 1152921504606846976, (6330285037 : ℚ) / 576460752303423488⟩, ⟨(-5575128133 : ℚ) / 576460752303423488, (11150256267 : ℚ) / 1152921504606846976⟩], ![⟨(-107315997013 : ℚ) / 576460752303423488, (6707249849 : ℚ) / 36028797018963968⟩, ⟨(-23934982857 : ℚ) / 288230376151711744, (47869965715 : ℚ) / 576460752303423488⟩, ⟨(-83896921177 : ℚ) / 1152921504606846976, (20974230295 : ℚ) / 288230376151711744⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state65, box65⟩

end ABCFlow.Leg8Tangent.Q1
