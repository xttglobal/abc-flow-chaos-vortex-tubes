/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-6221 : ℚ) / 144115188075855872, (49771 : ℚ) / 1152921504606846976⟩, ⟨(-39747 : ℚ) / 1152921504606846976, (19873 : ℚ) / 576460752303423488⟩, ⟨(-42407 : ℚ) / 1152921504606846976, (21203 : ℚ) / 576460752303423488⟩], ![⟨(-11121701 : ℚ) / 1152921504606846976, (11121703 : ℚ) / 1152921504606846976⟩, ⟨(-8924701 : ℚ) / 1152921504606846976, (8924703 : ℚ) / 1152921504606846976⟩, ⟨(-4766539 : ℚ) / 576460752303423488, (9533081 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state6, box6⟩

end ABCFlow.Leg7Tangent.Q2
