/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2366189902007 : ℚ) / 1152921504606846976, (2366189901313 : ℚ) / 1152921504606846976⟩, ⟨(-875451997691 : ℚ) / 1152921504606846976, (875451997709 : ℚ) / 1152921504606846976⟩, ⟨(-37292615379 : ℚ) / 144115188075855872, (298340923047 : ℚ) / 1152921504606846976⟩], ![⟨(-16664170287759 : ℚ) / 1152921504606846976, (16664170287325 : ℚ) / 1152921504606846976⟩, ⟨(-755156064709 : ℚ) / 144115188075855872, (6041248517663 : ℚ) / 1152921504606846976⟩, ⟨(-2025867082169 : ℚ) / 1152921504606846976, (2025867082171 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state121, box121⟩

end ABCFlow.Leg2Tangent.Q1
