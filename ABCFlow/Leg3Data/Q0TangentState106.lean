/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-82145462977 : ℚ) / 288230376151711744, (328581851411 : ℚ) / 1152921504606846976⟩, ⟨(-209302369707 : ℚ) / 1152921504606846976, (209302369677 : ℚ) / 1152921504606846976⟩, ⟨(-113402273733 : ℚ) / 1152921504606846976, (7087642109 : ℚ) / 72057594037927936⟩], ![⟨(-2943512995795 : ℚ) / 1152921504606846976, (2943512997597 : ℚ) / 1152921504606846976⟩, ⟨(-403417023537 : ℚ) / 288230376151711744, (1613668094153 : ℚ) / 1152921504606846976⟩, ⟨(-825576131521 : ℚ) / 1152921504606846976, (825576131515 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state106, box106⟩

end ABCFlow.Leg3Tangent.Q0
