/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2966351 : ℚ) / 144115188075855872, (23730785 : ℚ) / 1152921504606846976⟩, ⟨(-6954099 : ℚ) / 576460752303423488, (6954095 : ℚ) / 576460752303423488⟩, ⟨(-2681355 : ℚ) / 288230376151711744, (10725421 : ℚ) / 1152921504606846976⟩], ![⟨(-426973701 : ℚ) / 1152921504606846976, (426973737 : ℚ) / 1152921504606846976⟩, ⟨(-277181119 : ℚ) / 1152921504606846976, (138590575 : ℚ) / 576460752303423488⟩, ⟨(-119630671 : ℚ) / 576460752303423488, (239261343 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state28, box28⟩

end ABCFlow.Leg6Tangent.Q1
