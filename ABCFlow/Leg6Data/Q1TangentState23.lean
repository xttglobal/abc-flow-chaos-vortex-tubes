/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-5995469 : ℚ) / 1152921504606846976, (1498865 : ℚ) / 288230376151711744⟩, ⟨(-282349 : ℚ) / 72057594037927936, (564697 : ℚ) / 144115188075855872⟩, ⟨(-945591 : ℚ) / 576460752303423488, (118199 : ℚ) / 72057594037927936⟩], ![⟨(-40449613 : ℚ) / 576460752303423488, (80899233 : ℚ) / 1152921504606846976⟩, ⟨(-30584195 : ℚ) / 576460752303423488, (61168419 : ℚ) / 1152921504606846976⟩, ⟨(-7422907 : ℚ) / 288230376151711744, (7422907 : ℚ) / 288230376151711744⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state23, box23⟩

end ABCFlow.Leg6Tangent.Q1
