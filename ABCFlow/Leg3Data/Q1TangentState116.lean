/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-185149291023 : ℚ) / 288230376151711744, (740597164673 : ℚ) / 1152921504606846976⟩, ⟨(-555939702047 : ℚ) / 1152921504606846976, (138984925517 : ℚ) / 288230376151711744⟩, ⟨(-282467758825 : ℚ) / 1152921504606846976, (35308469855 : ℚ) / 144115188075855872⟩], ![⟨(-2852139630529 : ℚ) / 576460752303423488, (5704279261677 : ℚ) / 1152921504606846976⟩, ⟨(-2053875341897 : ℚ) / 576460752303423488, (4107750683793 : ℚ) / 1152921504606846976⟩, ⟨(-2047806566399 : ℚ) / 1152921504606846976, (2047806566405 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state116, box116⟩

end ABCFlow.Leg3Tangent.Q1
