/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-823833 : ℚ) / 288230376151711744, (3295315 : ℚ) / 1152921504606846976⟩, ⟨(-2336471 : ℚ) / 1152921504606846976, (584113 : ℚ) / 288230376151711744⟩, ⟨(-542551 : ℚ) / 1152921504606846976, (542551 : ℚ) / 1152921504606846976⟩], ![⟨(-784145131 : ℚ) / 1152921504606846976, (196036285 : ℚ) / 288230376151711744⟩, ⟨(-267557745 : ℚ) / 576460752303423488, (133778871 : ℚ) / 288230376151711744⟩, ⟨(-24295295 : ℚ) / 288230376151711744, (97181181 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state29, box29⟩

end ABCFlow.Leg3Tangent.Q2
