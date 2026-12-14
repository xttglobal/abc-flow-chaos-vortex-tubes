/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-165785 : ℚ) / 1152921504606846976, (41447 : ℚ) / 288230376151711744⟩, ⟨(-130297 : ℚ) / 1152921504606846976, (65149 : ℚ) / 576460752303423488⟩, ⟨(-94527 : ℚ) / 1152921504606846976, (94529 : ℚ) / 1152921504606846976⟩], ![⟨(-37698401 : ℚ) / 1152921504606846976, (37698403 : ℚ) / 1152921504606846976⟩, ⟨(-29717223 : ℚ) / 1152921504606846976, (14858613 : ℚ) / 576460752303423488⟩, ⟨(-21607635 : ℚ) / 1152921504606846976, (21607637 : ℚ) / 1152921504606846976⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state11, box11⟩

end ABCFlow.Leg7Tangent.Q2
