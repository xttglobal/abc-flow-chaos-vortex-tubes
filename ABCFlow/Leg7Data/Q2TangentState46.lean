/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-190303939 : ℚ) / 1152921504606846976, (190304333 : ℚ) / 1152921504606846976⟩, ⟨(-40470859 : ℚ) / 1152921504606846976, (40470883 : ℚ) / 1152921504606846976⟩, ⟨(-3871553 : ℚ) / 144115188075855872, (3871553 : ℚ) / 144115188075855872⟩], ![⟨(-4814079201 : ℚ) / 288230376151711744, (19256317213 : ℚ) / 1152921504606846976⟩, ⟨(-1808230799 : ℚ) / 1152921504606846976, (1808230819 : ℚ) / 1152921504606846976⟩, ⟨(-427380201 : ℚ) / 576460752303423488, (854760401 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state46, box46⟩

end ABCFlow.Leg7Tangent.Q2
