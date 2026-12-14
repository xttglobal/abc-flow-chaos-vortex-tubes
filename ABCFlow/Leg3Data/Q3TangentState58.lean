/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-2742310691 : ℚ) / 1152921504606846976, (1371155715 : ℚ) / 576460752303423488⟩, ⟨(-622686467 : ℚ) / 576460752303423488, (1245372937 : ℚ) / 1152921504606846976⟩, ⟨(-1075983449 : ℚ) / 1152921504606846976, (1075983447 : ℚ) / 1152921504606846976⟩], ![⟨(-32151846623 : ℚ) / 288230376151711744, (32151846181 : ℚ) / 288230376151711744⟩, ⟨(-14474115161 : ℚ) / 1152921504606846976, (14474115147 : ℚ) / 1152921504606846976⟩, ⟨(-6044657799 : ℚ) / 576460752303423488, (12089315595 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state58, box58⟩

end ABCFlow.Leg3Tangent.Q3
