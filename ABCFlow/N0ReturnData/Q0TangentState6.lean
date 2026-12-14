/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-49723 : ℚ) / 1152921504606846976, (24861 : ℚ) / 576460752303423488⟩, ⟨(-19507 : ℚ) / 576460752303423488, (39013 : ℚ) / 1152921504606846976⟩, ⟨(-1313 : ℚ) / 36028797018963968, (42017 : ℚ) / 1152921504606846976⟩], ![⟨(-1422823 : ℚ) / 144115188075855872, (5691291 : ℚ) / 576460752303423488⟩, ⟨(-8982707 : ℚ) / 1152921504606846976, (8982705 : ℚ) / 1152921504606846976⟩, ⟨(-9685937 : ℚ) / 1152921504606846976, (605371 : ℚ) / 72057594037927936⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state6, box6⟩

end ABCFlow.N0ReturnTangent.Q0
