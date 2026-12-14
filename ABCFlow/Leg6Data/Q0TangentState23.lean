/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-5994415 : ℚ) / 1152921504606846976, (5994413 : ℚ) / 1152921504606846976⟩, ⟨(-4518285 : ℚ) / 1152921504606846976, (1129571 : ℚ) / 288230376151711744⟩, ⟨(-236359 : ℚ) / 144115188075855872, (1890871 : ℚ) / 1152921504606846976⟩], ![⟨(-10110595 : ℚ) / 144115188075855872, (10110593 : ℚ) / 144115188075855872⟩, ⟨(-61176229 : ℚ) / 1152921504606846976, (61176215 : ℚ) / 1152921504606846976⟩, ⟨(-29685945 : ℚ) / 1152921504606846976, (3710743 : ℚ) / 144115188075855872⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state23, box23⟩

end ABCFlow.Leg6Tangent.Q0
