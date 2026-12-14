/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-415780257 : ℚ) / 288230376151711744, (1663121291 : ℚ) / 1152921504606846976⟩, ⟨(-594523553 : ℚ) / 1152921504606846976, (594523561 : ℚ) / 1152921504606846976⟩, ⟨(-484884735 : ℚ) / 1152921504606846976, (484884733 : ℚ) / 1152921504606846976⟩], ![⟨(-83900595823 : ℚ) / 1152921504606846976, (83900596237 : ℚ) / 1152921504606846976⟩, ⟨(-6692692069 : ℚ) / 1152921504606846976, (1673173019 : ℚ) / 288230376151711744⟩, ⟨(-4966282239 : ℚ) / 1152921504606846976, (4966282239 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state55, box55⟩

end ABCFlow.Leg8Tangent.Q3
