/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-25477 : ℚ) / 72057594037927936, (203817 : ℚ) / 576460752303423488⟩, ⟨(-293649 : ℚ) / 1152921504606846976, (293651 : ℚ) / 1152921504606846976⟩, ⟨(-52911 : ℚ) / 576460752303423488, (105825 : ℚ) / 1152921504606846976⟩], ![⟨(-11951749 : ℚ) / 144115188075855872, (47806997 : ℚ) / 576460752303423488⟩, ⟨(-68973197 : ℚ) / 1152921504606846976, (34486599 : ℚ) / 576460752303423488⟩, ⟨(-24777527 : ℚ) / 1152921504606846976, (24777527 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state16, box16⟩

end ABCFlow.N0ReturnTangent.Q1
