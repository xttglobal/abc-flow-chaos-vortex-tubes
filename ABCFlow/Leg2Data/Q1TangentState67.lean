/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-2921120389 : ℚ) / 288230376151711744, (5842240319 : ℚ) / 576460752303423488⟩, ⟨(-1655112203 : ℚ) / 144115188075855872, (3310224405 : ℚ) / 288230376151711744⟩, ⟨(-6026231591 : ℚ) / 576460752303423488, (12052463185 : ℚ) / 1152921504606846976⟩], ![⟨(-191369347717 : ℚ) / 1152921504606846976, (23921168383 : ℚ) / 144115188075855872⟩, ⟨(-113722167405 : ℚ) / 1152921504606846976, (113722167401 : ℚ) / 1152921504606846976⟩, ⟨(-3215842477 : ℚ) / 36028797018963968, (51453479633 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state67, box67⟩

end ABCFlow.Leg2Tangent.Q1
