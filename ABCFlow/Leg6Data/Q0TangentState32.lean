/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-10034869 : ℚ) / 288230376151711744, (40139471 : ℚ) / 1152921504606846976⟩, ⟨(-30713545 : ℚ) / 1152921504606846976, (3839193 : ℚ) / 144115188075855872⟩, ⟨(-24032483 : ℚ) / 1152921504606846976, (24032483 : ℚ) / 1152921504606846976⟩], ![⟨(-940269403 : ℚ) / 1152921504606846976, (117533671 : ℚ) / 144115188075855872⟩, ⟨(-808886683 : ℚ) / 1152921504606846976, (808886669 : ℚ) / 1152921504606846976⟩, ⟨(-673195795 : ℚ) / 1152921504606846976, (673195789 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state32, box32⟩

end ABCFlow.Leg6Tangent.Q0
