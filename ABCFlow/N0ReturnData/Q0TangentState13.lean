/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-255033 : ℚ) / 1152921504606846976, (127517 : ℚ) / 576460752303423488⟩, ⟨(-181363 : ℚ) / 1152921504606846976, (181361 : ℚ) / 1152921504606846976⟩, ⟨(-107043 : ℚ) / 1152921504606846976, (107043 : ℚ) / 1152921504606846976⟩], ![⟨(-59879025 : ℚ) / 1152921504606846976, (14969757 : ℚ) / 288230376151711744⟩, ⟨(-5339449 : ℚ) / 144115188075855872, (21357795 : ℚ) / 576460752303423488⟩, ⟨(-25280021 : ℚ) / 1152921504606846976, (12640011 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state13, box13⟩

end ABCFlow.N0ReturnTangent.Q0
