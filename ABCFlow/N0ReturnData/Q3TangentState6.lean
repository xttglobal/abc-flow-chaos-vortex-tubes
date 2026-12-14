/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-12427 : ℚ) / 288230376151711744, (12427 : ℚ) / 288230376151711744⟩, ⟨(-9755 : ℚ) / 288230376151711744, (19511 : ℚ) / 576460752303423488⟩, ⟨(-42015 : ℚ) / 1152921504606846976, (42015 : ℚ) / 1152921504606846976⟩], ![⟨(-11379235 : ℚ) / 1152921504606846976, (11379235 : ℚ) / 1152921504606846976⟩, ⟨(-2245897 : ℚ) / 288230376151711744, (2245897 : ℚ) / 288230376151711744⟩, ⟨(-9684729 : ℚ) / 1152921504606846976, (9684729 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state6, box6⟩

end ABCFlow.N0ReturnTangent.Q3
