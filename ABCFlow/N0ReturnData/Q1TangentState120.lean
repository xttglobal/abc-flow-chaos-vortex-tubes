/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-144485325171 : ℚ) / 72057594037927936, (1155882601633 : ℚ) / 576460752303423488⟩, ⟨(-1028833557433 : ℚ) / 1152921504606846976, (1028833557409 : ℚ) / 1152921504606846976⟩, ⟨(-179524086287 : ℚ) / 576460752303423488, (359048172553 : ℚ) / 1152921504606846976⟩], ![⟨(-940365730815 : ℚ) / 72057594037927936, (15045851693653 : ℚ) / 1152921504606846976⟩, ⟨(-204897591617 : ℚ) / 36028797018963968, (6556722931775 : ℚ) / 1152921504606846976⟩, ⟨(-35177979797 : ℚ) / 18014398509481984, (2251390707033 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state120, box120⟩

end ABCFlow.N0ReturnTangent.Q1
