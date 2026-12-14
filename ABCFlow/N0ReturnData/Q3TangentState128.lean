/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5794046889365 : ℚ) / 1152921504606846976, (5794046889959 : ℚ) / 1152921504606846976⟩, ⟨(-749545552631 : ℚ) / 1152921504606846976, (374772776315 : ℚ) / 576460752303423488⟩, ⟨(-204285722201 : ℚ) / 1152921504606846976, (204285722199 : ℚ) / 1152921504606846976⟩], ![⟨(-1177868579771 : ℚ) / 36028797018963968, (18845897275421 : ℚ) / 576460752303423488⟩, ⟨(-4780818166169 : ℚ) / 1152921504606846976, (4780818166163 : ℚ) / 1152921504606846976⟩, ⟨(-1282153550533 : ℚ) / 1152921504606846976, (1282153550531 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state128, box128⟩

end ABCFlow.N0ReturnTangent.Q3
