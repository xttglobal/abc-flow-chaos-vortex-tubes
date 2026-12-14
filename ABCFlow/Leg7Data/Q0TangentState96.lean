/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-484425962717 : ℚ) / 576460752303423488, (968851920007 : ℚ) / 1152921504606846976⟩, ⟨(-112799107727 : ℚ) / 1152921504606846976, (112799107725 : ℚ) / 1152921504606846976⟩, ⟨(-40932696385 : ℚ) / 576460752303423488, (40932696383 : ℚ) / 576460752303423488⟩], ![⟨(-7636259971879 : ℚ) / 1152921504606846976, (1909064993053 : ℚ) / 288230376151711744⟩, ⟨(-839230044295 : ℚ) / 1152921504606846976, (104903755535 : ℚ) / 144115188075855872⟩, ⟨(-600008402297 : ℚ) / 1152921504606846976, (600008402307 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state96, box96⟩

end ABCFlow.Leg7Tangent.Q0
