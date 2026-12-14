/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-276681395979 : ℚ) / 1152921504606846976, (138340697611 : ℚ) / 576460752303423488⟩, ⟨(-13312211533 : ℚ) / 576460752303423488, (13312211529 : ℚ) / 576460752303423488⟩, ⟨(-273060417 : ℚ) / 288230376151711744, (1092241667 : ℚ) / 1152921504606846976⟩], ![⟨(-2246878033691 : ℚ) / 576460752303423488, (2246878033593 : ℚ) / 576460752303423488⟩, ⟨(-416034453275 : ℚ) / 1152921504606846976, (208017226619 : ℚ) / 576460752303423488⟩, ⟨(-9099612489 : ℚ) / 1152921504606846976, (1137451561 : ℚ) / 144115188075855872⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state113, box113⟩

end ABCFlow.Leg6Tangent.Q3
