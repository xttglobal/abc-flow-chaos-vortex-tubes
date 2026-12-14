/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-318583121757 : ℚ) / 576460752303423488, (637166238353 : ℚ) / 1152921504606846976⟩, ⟨(-45670947105 : ℚ) / 144115188075855872, (365367576849 : ℚ) / 1152921504606846976⟩, ⟨(-86291632509 : ℚ) / 576460752303423488, (172583265011 : ℚ) / 1152921504606846976⟩], ![⟨(-608007593945 : ℚ) / 144115188075855872, (4864060752117 : ℚ) / 1152921504606846976⟩, ⟨(-603370282535 : ℚ) / 288230376151711744, (2413481130133 : ℚ) / 1152921504606846976⟩, ⟨(-1075704809947 : ℚ) / 1152921504606846976, (1075704809951 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state106, box106⟩

end ABCFlow.Leg7Tangent.Q1
