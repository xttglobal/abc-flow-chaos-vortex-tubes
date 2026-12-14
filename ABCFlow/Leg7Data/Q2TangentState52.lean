/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-187864641 : ℚ) / 288230376151711744, (751459585 : ℚ) / 1152921504606846976⟩, ⟨(-187776551 : ℚ) / 1152921504606846976, (23472071 : ℚ) / 144115188075855872⟩, ⟨(-164853003 : ℚ) / 1152921504606846976, (164853001 : ℚ) / 1152921504606846976⟩], ![⟨(-53510258767 : ℚ) / 1152921504606846976, (3344391239 : ℚ) / 72057594037927936⟩, ⟨(-852546905 : ℚ) / 288230376151711744, (3410187635 : ℚ) / 1152921504606846976⟩, ⟨(-2315818521 : ℚ) / 1152921504606846976, (1157909261 : ℚ) / 576460752303423488⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state52, box52⟩

end ABCFlow.Leg7Tangent.Q2
