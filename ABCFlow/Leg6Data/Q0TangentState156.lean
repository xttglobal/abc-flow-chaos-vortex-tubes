/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State156
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box156 : Fin 2 → JetChecker.Box := ![![⟨(-1026250941655 : ℚ) / 288230376151711744, (256562736047 : ℚ) / 72057594037927936⟩, ⟨(-39676857593 : ℚ) / 144115188075855872, (317414860807 : ℚ) / 1152921504606846976⟩, ⟨(-210609740053 : ℚ) / 1152921504606846976, (210609740059 : ℚ) / 1152921504606846976⟩], ![⟨(-656714860705 : ℚ) / 18014398509481984, (42029751083335 : ℚ) / 1152921504606846976⟩, ⟨(-1941064634853 : ℚ) / 1152921504606846976, (1941064634849 : ℚ) / 1152921504606846976⟩, ⟨(-302083181725 : ℚ) / 288230376151711744, (75520795431 : ℚ) / 72057594037927936⟩]]

def state156 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state156, box156⟩

end ABCFlow.Leg6Tangent.Q0
