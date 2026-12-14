/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-60040147 : ℚ) / 1152921504606846976, (30019999 : ℚ) / 576460752303423488⟩, ⟨(-15281051 : ℚ) / 1152921504606846976, (7640517 : ℚ) / 576460752303423488⟩, ⟨(-9001909 : ℚ) / 1152921504606846976, (4500953 : ℚ) / 576460752303423488⟩], ![⟨(-7768800139 : ℚ) / 1152921504606846976, (3884400097 : ℚ) / 576460752303423488⟩, ⟨(-301318731 : ℚ) / 288230376151711744, (1205274927 : ℚ) / 1152921504606846976⟩, ⟨(-416225375 : ℚ) / 1152921504606846976, (416225373 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state41, box41⟩

end ABCFlow.N0ReturnTangent.Q2
