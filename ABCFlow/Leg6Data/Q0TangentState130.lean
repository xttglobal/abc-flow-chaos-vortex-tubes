/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-15910214433 : ℚ) / 36028797018963968, (509126865381 : ℚ) / 1152921504606846976⟩, ⟨(-24112119855 : ℚ) / 288230376151711744, (96448479613 : ℚ) / 1152921504606846976⟩, ⟨(-64265649045 : ℚ) / 1152921504606846976, (64265649047 : ℚ) / 1152921504606846976⟩], ![⟨(-3869028569035 : ℚ) / 576460752303423488, (967257142191 : ℚ) / 144115188075855872⟩, ⟨(-197775200047 : ℚ) / 288230376151711744, (395550400093 : ℚ) / 576460752303423488⟩, ⟨(-404640885887 : ℚ) / 1152921504606846976, (202320442943 : ℚ) / 576460752303423488⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state130, box130⟩

end ABCFlow.Leg6Tangent.Q0
