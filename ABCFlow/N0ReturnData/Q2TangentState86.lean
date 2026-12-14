/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-247664250695 : ℚ) / 1152921504606846976, (61916062267 : ℚ) / 288230376151711744⟩, ⟨(-76306064545 : ℚ) / 1152921504606846976, (38153032271 : ℚ) / 576460752303423488⟩, ⟨(-55507874491 : ℚ) / 1152921504606846976, (55507874489 : ℚ) / 1152921504606846976⟩], ![⟨(-2009446543715 : ℚ) / 1152921504606846976, (2009446544323 : ℚ) / 1152921504606846976⟩, ⟨(-295661459167 : ℚ) / 576460752303423488, (591322918327 : ℚ) / 1152921504606846976⟩, ⟨(-214861059967 : ℚ) / 576460752303423488, (429722119939 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state86, box86⟩

end ABCFlow.N0ReturnTangent.Q2
