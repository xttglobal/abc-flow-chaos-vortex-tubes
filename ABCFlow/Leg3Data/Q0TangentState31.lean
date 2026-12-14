/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-618759 : ℚ) / 144115188075855872, (4950071 : ℚ) / 1152921504606846976⟩, ⟨(-3214455 : ℚ) / 1152921504606846976, (1607221 : ℚ) / 576460752303423488⟩, ⟨(-854993 : ℚ) / 1152921504606846976, (854993 : ℚ) / 1152921504606846976⟩], ![⟨(-556101615 : ℚ) / 576460752303423488, (278050813 : ℚ) / 288230376151711744⟩, ⟨(-672525493 : ℚ) / 1152921504606846976, (672525511 : ℚ) / 1152921504606846976⟩, ⟨(-130591735 : ℚ) / 1152921504606846976, (130591735 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state31, box31⟩

end ABCFlow.Leg3Tangent.Q0
