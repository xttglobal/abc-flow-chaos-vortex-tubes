/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-35439 : ℚ) / 576460752303423488, (35439 : ℚ) / 576460752303423488⟩, ⟨(-35345 : ℚ) / 576460752303423488, (2209 : ℚ) / 36028797018963968⟩, ⟨(-50901 : ℚ) / 1152921504606846976, (12725 : ℚ) / 288230376151711744⟩], ![⟨(-16417147 : ℚ) / 1152921504606846976, (4104287 : ℚ) / 288230376151711744⟩, ⟨(-8230335 : ℚ) / 576460752303423488, (128599 : ℚ) / 9007199254740992⟩, ⟨(-11876481 : ℚ) / 1152921504606846976, (92785 : ℚ) / 9007199254740992⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state8, box8⟩

end ABCFlow.N0ReturnTangent.Q2
