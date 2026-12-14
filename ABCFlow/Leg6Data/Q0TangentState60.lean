/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1937798257 : ℚ) / 1152921504606846976, (968899085 : ℚ) / 576460752303423488⟩, ⟨(-40986351 : ℚ) / 576460752303423488, (81972703 : ℚ) / 1152921504606846976⟩, ⟨(-5321203 : ℚ) / 72057594037927936, (42569621 : ℚ) / 576460752303423488⟩], ![⟨(-58207425193 : ℚ) / 1152921504606846976, (909491017 : ℚ) / 18014398509481984⟩, ⟨(-66901405 : ℚ) / 36028797018963968, (2140844955 : ℚ) / 1152921504606846976⟩, ⟨(-2242464559 : ℚ) / 1152921504606846976, (1121232277 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state60, box60⟩

end ABCFlow.Leg6Tangent.Q0
