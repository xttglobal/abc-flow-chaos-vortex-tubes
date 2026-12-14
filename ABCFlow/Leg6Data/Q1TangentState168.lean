/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State168
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box168 : Fin 2 → JetChecker.Box := ![![⟨(-1983560438391 : ℚ) / 1152921504606846976, (991780221149 : ℚ) / 576460752303423488⟩, ⟨(-567672965377 : ℚ) / 576460752303423488, (1135345930845 : ℚ) / 1152921504606846976⟩, ⟨(-311111456527 : ℚ) / 576460752303423488, (622222913063 : ℚ) / 1152921504606846976⟩], ![⟨(-9454664302727 : ℚ) / 576460752303423488, (9454664300705 : ℚ) / 576460752303423488⟩, ⟨(-6046520073895 : ℚ) / 1152921504606846976, (1511630018461 : ℚ) / 288230376151711744⟩, ⟨(-3067952459341 : ℚ) / 1152921504606846976, (3067952459333 : ℚ) / 1152921504606846976⟩]]

def state168 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state168, box168⟩

end ABCFlow.Leg6Tangent.Q1
