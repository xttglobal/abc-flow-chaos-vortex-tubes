/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-1085283 : ℚ) / 4503599627370496, (69458161 : ℚ) / 288230376151711744⟩, ⟨(-58676209 : ℚ) / 1152921504606846976, (58676217 : ℚ) / 1152921504606846976⟩, ⟨(-49174337 : ℚ) / 1152921504606846976, (768349 : ℚ) / 18014398509481984⟩], ![⟨(-25553823825 : ℚ) / 1152921504606846976, (25553824083 : ℚ) / 1152921504606846976⟩, ⟨(-432104229 : ℚ) / 288230376151711744, (1728416921 : ℚ) / 1152921504606846976⟩, ⟨(-477314067 : ℚ) / 576460752303423488, (477314067 : ℚ) / 576460752303423488⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state48, box48⟩

end ABCFlow.N0ReturnTangent.Q1
