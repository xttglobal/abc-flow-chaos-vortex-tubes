/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-321785483503 : ℚ) / 576460752303423488, (643570968469 : ℚ) / 1152921504606846976⟩, ⟨(-199564588819 : ℚ) / 288230376151711744, (399129177637 : ℚ) / 576460752303423488⟩, ⟨(-637414865271 : ℚ) / 1152921504606846976, (637414865267 : ℚ) / 1152921504606846976⟩], ![⟨(-4439247914947 : ℚ) / 1152921504606846976, (4439247916491 : ℚ) / 1152921504606846976⟩, ⟨(-5085618817085 : ℚ) / 1152921504606846976, (5085618817087 : ℚ) / 1152921504606846976⟩, ⟨(-3949775742311 : ℚ) / 1152921504606846976, (3949775742369 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state114, box114⟩

end ABCFlow.Leg7Tangent.Q2
