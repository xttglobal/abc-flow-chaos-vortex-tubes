/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-2572430057 : ℚ) / 1152921504606846976, (2572432391 : ℚ) / 1152921504606846976⟩, ⟨(-551807047 : ℚ) / 576460752303423488, (551807051 : ℚ) / 576460752303423488⟩, ⟨(-461603625 : ℚ) / 576460752303423488, (461603625 : ℚ) / 576460752303423488⟩], ![⟨(-132059491447 : ℚ) / 1152921504606846976, (8253718029 : ℚ) / 72057594037927936⟩, ⟨(-3115758263 : ℚ) / 288230376151711744, (12463033043 : ℚ) / 1152921504606846976⟩, ⟨(-10003786273 : ℚ) / 1152921504606846976, (5001893137 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state58, box58⟩

end ABCFlow.Leg4Tangent.Q1
