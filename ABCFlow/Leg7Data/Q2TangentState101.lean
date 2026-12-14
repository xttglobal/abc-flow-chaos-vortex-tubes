/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-245949585419 : ℚ) / 288230376151711744, (983798347209 : ℚ) / 1152921504606846976⟩, ⟨(-86708586961 : ℚ) / 576460752303423488, (86708586961 : ℚ) / 576460752303423488⟩, ⟨(-3196434187 : ℚ) / 36028797018963968, (102285893985 : ℚ) / 1152921504606846976⟩], ![⟨(-1918487519421 : ℚ) / 288230376151711744, (7673950083557 : ℚ) / 1152921504606846976⟩, ⟨(-74999103077 : ℚ) / 72057594037927936, (1199985649213 : ℚ) / 1152921504606846976⟩, ⟨(-673144389815 : ℚ) / 1152921504606846976, (673144389827 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state101, box101⟩

end ABCFlow.Leg7Tangent.Q2
