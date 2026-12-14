/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-679 : ℚ) / 1125899906842624, (695297 : ℚ) / 1152921504606846976⟩, ⟨(-563919 : ℚ) / 1152921504606846976, (563917 : ℚ) / 1152921504606846976⟩, ⟨(-123149 : ℚ) / 1152921504606846976, (123149 : ℚ) / 1152921504606846976⟩], ![⟨(-160635421 : ℚ) / 1152921504606846976, (160635425 : ℚ) / 1152921504606846976⟩, ⟨(-65189321 : ℚ) / 576460752303423488, (130378641 : ℚ) / 1152921504606846976⟩, ⟨(-27317149 : ℚ) / 1152921504606846976, (27317149 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state20, box20⟩

end ABCFlow.N0ReturnTangent.Q0
