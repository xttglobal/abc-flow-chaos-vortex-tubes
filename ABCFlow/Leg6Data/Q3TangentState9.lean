/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-101513 : ℚ) / 1152921504606846976, (12689 : ℚ) / 144115188075855872⟩, ⟨(-125031 : ℚ) / 1152921504606846976, (125035 : ℚ) / 1152921504606846976⟩, ⟨(-3231 : ℚ) / 72057594037927936, (25847 : ℚ) / 576460752303423488⟩], ![⟨(-481191 : ℚ) / 576460752303423488, (60149 : ℚ) / 72057594037927936⟩, ⟨(-592561 : ℚ) / 576460752303423488, (592561 : ℚ) / 576460752303423488⟩, ⟨(-124555 : ℚ) / 288230376151711744, (498219 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state9, box9⟩

end ABCFlow.Leg6Tangent.Q3
