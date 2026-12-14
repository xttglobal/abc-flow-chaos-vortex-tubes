/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2965615 : ℚ) / 144115188075855872, (23724911 : ℚ) / 1152921504606846976⟩, ⟨(-13905275 : ℚ) / 1152921504606846976, (13905267 : ℚ) / 1152921504606846976⟩, ⟨(-10726105 : ℚ) / 1152921504606846976, (5363051 : ℚ) / 576460752303423488⟩], ![⟨(-426870387 : ℚ) / 1152921504606846976, (213435195 : ℚ) / 576460752303423488⟩, ⟨(-69285021 : ℚ) / 288230376151711744, (17321255 : ℚ) / 72057594037927936⟩, ⟨(-14954929 : ℚ) / 72057594037927936, (14954929 : ℚ) / 72057594037927936⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state28, box28⟩

end ABCFlow.Leg6Tangent.Q2
