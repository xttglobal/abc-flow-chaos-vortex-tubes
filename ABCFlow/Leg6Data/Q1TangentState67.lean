/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3060786963 : ℚ) / 1152921504606846976, (3060786927 : ℚ) / 1152921504606846976⟩, ⟨(-41809793 : ℚ) / 144115188075855872, (334478341 : ℚ) / 1152921504606846976⟩, ⟨(-93038525 : ℚ) / 288230376151711744, (372154093 : ℚ) / 1152921504606846976⟩], ![⟨(-87844801069 : ℚ) / 1152921504606846976, (43922400445 : ℚ) / 576460752303423488⟩, ⟨(-2917963877 : ℚ) / 576460752303423488, (5835927763 : ℚ) / 1152921504606846976⟩, ⟨(-25446647 : ℚ) / 4503599627370496, (6514341635 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state67, box67⟩

end ABCFlow.Leg6Tangent.Q1
