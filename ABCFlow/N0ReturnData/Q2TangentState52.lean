/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-712740789 : ℚ) / 1152921504606846976, (712739943 : ℚ) / 1152921504606846976⟩, ⟨(-94665339 : ℚ) / 576460752303423488, (189330667 : ℚ) / 1152921504606846976⟩, ⟨(-82475177 : ℚ) / 576460752303423488, (82475177 : ℚ) / 576460752303423488⟩], ![⟨(-50332147395 : ℚ) / 1152921504606846976, (50332147703 : ℚ) / 1152921504606846976⟩, ⟨(-3069507887 : ℚ) / 1152921504606846976, (3069507889 : ℚ) / 1152921504606846976⟩, ⟨(-2147318441 : ℚ) / 1152921504606846976, (1073659221 : ℚ) / 576460752303423488⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state52, box52⟩

end ABCFlow.N0ReturnTangent.Q2
