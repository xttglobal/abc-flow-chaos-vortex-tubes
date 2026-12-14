/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-29877275429 : ℚ) / 1152921504606846976, (14938638275 : ℚ) / 576460752303423488⟩, ⟨(-18190124225 : ℚ) / 576460752303423488, (36380248467 : ℚ) / 1152921504606846976⟩, ⟨(-14994212821 : ℚ) / 576460752303423488, (29988425643 : ℚ) / 1152921504606846976⟩], ![⟨(-296877277057 : ℚ) / 1152921504606846976, (296877275629 : ℚ) / 1152921504606846976⟩, ⟨(-74774948205 : ℚ) / 288230376151711744, (299099792809 : ℚ) / 1152921504606846976⟩, ⟨(-61253603127 : ℚ) / 288230376151711744, (61253603127 : ℚ) / 288230376151711744⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state75, box75⟩

end ABCFlow.Leg4Tangent.Q1
