/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1991898909 : ℚ) / 1152921504606846976, (1991897399 : ℚ) / 1152921504606846976⟩, ⟨(-785859529 : ℚ) / 1152921504606846976, (785859519 : ℚ) / 1152921504606846976⟩, ⟨(-640096017 : ℚ) / 1152921504606846976, (320048009 : ℚ) / 576460752303423488⟩], ![⟨(-97075733951 : ℚ) / 1152921504606846976, (97075734501 : ℚ) / 1152921504606846976⟩, ⟨(-8710520061 : ℚ) / 1152921504606846976, (8710520063 : ℚ) / 1152921504606846976⟩, ⟨(-6635670769 : ℚ) / 1152921504606846976, (6635670769 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state56, box56⟩

end ABCFlow.N0ReturnTangent.Q2
