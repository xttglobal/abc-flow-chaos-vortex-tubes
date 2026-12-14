/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-665473903831 : ℚ) / 576460752303423488, (332736951611 : ℚ) / 288230376151711744⟩, ⟨(-252478063783 : ℚ) / 288230376151711744, (504956127551 : ℚ) / 576460752303423488⟩, ⟨(-17872711817 : ℚ) / 36028797018963968, (285963389059 : ℚ) / 576460752303423488⟩], ![⟨(-8693867696625 : ℚ) / 1152921504606846976, (271683365521 : ℚ) / 36028797018963968⟩, ⟨(-6346723777709 : ℚ) / 1152921504606846976, (793340472217 : ℚ) / 144115188075855872⟩, ⟨(-3527831532311 : ℚ) / 1152921504606846976, (3527831532351 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state117, box117⟩

end ABCFlow.Leg7Tangent.Q0
