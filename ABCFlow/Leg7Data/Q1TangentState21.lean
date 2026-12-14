/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-828627 : ℚ) / 1152921504606846976, (828619 : ℚ) / 1152921504606846976⟩, ⟨(-667857 : ℚ) / 1152921504606846976, (667841 : ℚ) / 1152921504606846976⟩, ⟨(-8737 : ℚ) / 72057594037927936, (69895 : ℚ) / 576460752303423488⟩], ![⟨(-185535593 : ℚ) / 1152921504606846976, (185535593 : ℚ) / 1152921504606846976⟩, ⟨(-74824803 : ℚ) / 576460752303423488, (149649605 : ℚ) / 1152921504606846976⟩, ⟨(-29952599 : ℚ) / 1152921504606846976, (29952597 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state21, box21⟩

end ABCFlow.Leg7Tangent.Q1
