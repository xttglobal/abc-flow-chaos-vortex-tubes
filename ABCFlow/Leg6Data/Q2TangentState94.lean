/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-2441456143 : ℚ) / 288230376151711744, (9765824555 : ℚ) / 1152921504606846976⟩, ⟨(-6178908395 : ℚ) / 576460752303423488, (6178908473 : ℚ) / 576460752303423488⟩, ⟨(-354184117 : ℚ) / 1152921504606846976, (22136507 : ℚ) / 72057594037927936⟩], ![⟨(-175397645097 : ℚ) / 1152921504606846976, (175397645119 : ℚ) / 1152921504606846976⟩, ⟨(-6174631227 : ℚ) / 36028797018963968, (49397049837 : ℚ) / 288230376151711744⟩, ⟨(-1419960051 : ℚ) / 288230376151711744, (2839920101 : ℚ) / 576460752303423488⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state94, box94⟩

end ABCFlow.Leg6Tangent.Q2
