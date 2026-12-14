/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-38690227 : ℚ) / 1152921504606846976, (38690251 : ℚ) / 1152921504606846976⟩, ⟨(-11469673 : ℚ) / 1152921504606846976, (11469693 : ℚ) / 1152921504606846976⟩, ⟨(-2905285 : ℚ) / 576460752303423488, (5810569 : ℚ) / 1152921504606846976⟩], ![⟨(-5472990051 : ℚ) / 1152921504606846976, (5472989965 : ℚ) / 1152921504606846976⟩, ⟨(-563691441 : ℚ) / 576460752303423488, (70461429 : ℚ) / 72057594037927936⟩, ⟨(-341456363 : ℚ) / 1152921504606846976, (341456363 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state39, box39⟩

end ABCFlow.N0ReturnTangent.Q3
