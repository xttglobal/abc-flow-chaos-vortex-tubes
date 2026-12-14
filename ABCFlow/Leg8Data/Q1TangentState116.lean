/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-271892690957 : ℚ) / 288230376151711744, (1087570763899 : ℚ) / 1152921504606846976⟩, ⟨(-815144169415 : ℚ) / 1152921504606846976, (815144169421 : ℚ) / 1152921504606846976⟩, ⟨(-415603587413 : ℚ) / 1152921504606846976, (415603587423 : ℚ) / 1152921504606846976⟩], ![⟨(-6745811793173 : ℚ) / 1152921504606846976, (843226474211 : ℚ) / 144115188075855872⟩, ⟨(-4862464075209 : ℚ) / 1152921504606846976, (4862464075215 : ℚ) / 1152921504606846976⟩, ⟨(-608367355489 : ℚ) / 288230376151711744, (1216734710989 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state116, box116⟩

end ABCFlow.Leg8Tangent.Q1
