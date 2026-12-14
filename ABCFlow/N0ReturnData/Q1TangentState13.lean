/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-31879 : ℚ) / 144115188075855872, (127517 : ℚ) / 576460752303423488⟩, ⟨(-181349 : ℚ) / 1152921504606846976, (181351 : ℚ) / 1152921504606846976⟩, ⟨(-53515 : ℚ) / 576460752303423488, (53517 : ℚ) / 576460752303423488⟩], ![⟨(-59877867 : ℚ) / 1152921504606846976, (59877871 : ℚ) / 1152921504606846976⟩, ⟨(-21355529 : ℚ) / 576460752303423488, (21355529 : ℚ) / 576460752303423488⟩, ⟨(-25277609 : ℚ) / 1152921504606846976, (25277609 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state13, box13⟩

end ABCFlow.N0ReturnTangent.Q1
