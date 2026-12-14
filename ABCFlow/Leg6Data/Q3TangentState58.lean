/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-368817415 : ℚ) / 288230376151711744, (737634765 : ℚ) / 576460752303423488⟩, ⟨(-35598685 : ℚ) / 576460752303423488, (35598685 : ℚ) / 576460752303423488⟩, ⟨(-74918185 : ℚ) / 1152921504606846976, (37459091 : ℚ) / 576460752303423488⟩], ![⟨(-11122924899 : ℚ) / 288230376151711744, (44491699631 : ℚ) / 1152921504606846976⟩, ⟨(-2015448399 : ℚ) / 1152921504606846976, (125965525 : ℚ) / 72057594037927936⟩, ⟨(-1081119273 : ℚ) / 576460752303423488, (2162238549 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state58, box58⟩

end ABCFlow.Leg6Tangent.Q3
