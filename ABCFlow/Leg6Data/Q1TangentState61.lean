/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-1095227155 : ℚ) / 576460752303423488, (2190454283 : ℚ) / 1152921504606846976⟩, ⟨(-97119407 : ℚ) / 1152921504606846976, (24279851 : ℚ) / 288230376151711744⟩, ⟨(-2982005 : ℚ) / 36028797018963968, (23856039 : ℚ) / 288230376151711744⟩], ![⟨(-65557862179 : ℚ) / 1152921504606846976, (65557862037 : ℚ) / 1152921504606846976⟩, ⟨(-598412943 : ℚ) / 288230376151711744, (598412945 : ℚ) / 288230376151711744⟩, ⟨(-2357122271 : ℚ) / 1152921504606846976, (2357122275 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state61, box61⟩

end ABCFlow.Leg6Tangent.Q1
