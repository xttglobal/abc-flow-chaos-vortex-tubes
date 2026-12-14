/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-107714290217 : ℚ) / 576460752303423488, (107714290403 : ℚ) / 576460752303423488⟩, ⟨(-9270286635 : ℚ) / 144115188075855872, (74162293089 : ℚ) / 1152921504606846976⟩, ⟨(-29900510089 : ℚ) / 576460752303423488, (29900510089 : ℚ) / 576460752303423488⟩], ![⟨(-1752103413071 : ℚ) / 1152921504606846976, (1752103411903 : ℚ) / 1152921504606846976⟩, ⟨(-71948839517 : ℚ) / 144115188075855872, (287795358063 : ℚ) / 576460752303423488⟩, ⟨(-463657137771 : ℚ) / 1152921504606846976, (463657137773 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state85, box85⟩

end ABCFlow.N0ReturnTangent.Q3
