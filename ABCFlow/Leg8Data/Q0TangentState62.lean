/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-279935035 : ℚ) / 36028797018963968, (8957920435 : ℚ) / 1152921504606846976⟩, ⟨(-5362028127 : ℚ) / 1152921504606846976, (2681014063 : ℚ) / 576460752303423488⟩, ⟨(-6298878695 : ℚ) / 1152921504606846976, (6298878693 : ℚ) / 1152921504606846976⟩], ![⟨(-199342944701 : ℚ) / 1152921504606846976, (199342948623 : ℚ) / 1152921504606846976⟩, ⟨(-10913028021 : ℚ) / 288230376151711744, (21826056045 : ℚ) / 576460752303423488⟩, ⟨(-12642030271 : ℚ) / 288230376151711744, (50568121085 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state62, box62⟩

end ABCFlow.Leg8Tangent.Q0
