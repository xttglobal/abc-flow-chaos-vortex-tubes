/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-595931 : ℚ) / 1152921504606846976, (37245 : ℚ) / 72057594037927936⟩, ⟨(-477735 : ℚ) / 1152921504606846976, (477741 : ℚ) / 1152921504606846976⟩, ⟨(-113781 : ℚ) / 1152921504606846976, (113781 : ℚ) / 1152921504606846976⟩], ![⟨(-69194825 : ℚ) / 576460752303423488, (8649353 : ℚ) / 72057594037927936⟩, ⟨(-55498273 : ℚ) / 576460752303423488, (110996539 : ℚ) / 1152921504606846976⟩, ⟨(-3210823 : ℚ) / 144115188075855872, (3210823 : ℚ) / 144115188075855872⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state19, box19⟩

end ABCFlow.N0ReturnTangent.Q3
