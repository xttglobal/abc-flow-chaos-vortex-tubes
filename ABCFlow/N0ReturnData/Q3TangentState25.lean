/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1701109 : ℚ) / 1152921504606846976, (1701099 : ℚ) / 1152921504606846976⟩, ⟨(-1343613 : ℚ) / 1152921504606846976, (1343625 : ℚ) / 1152921504606846976⟩, ⟨(-259809 : ℚ) / 1152921504606846976, (259807 : ℚ) / 1152921504606846976⟩], ![⟨(-47258137 : ℚ) / 144115188075855872, (5907267 : ℚ) / 18014398509481984⟩, ⟨(-297393287 : ℚ) / 1152921504606846976, (148696639 : ℚ) / 576460752303423488⟩, ⟨(-51247963 : ℚ) / 1152921504606846976, (51247963 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state25, box25⟩

end ABCFlow.N0ReturnTangent.Q3
