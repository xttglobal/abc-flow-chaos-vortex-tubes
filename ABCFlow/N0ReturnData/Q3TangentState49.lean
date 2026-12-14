/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-349128161 : ℚ) / 1152921504606846976, (174564143 : ℚ) / 576460752303423488⟩, ⟨(-38196699 : ℚ) / 576460752303423488, (76393411 : ℚ) / 1152921504606846976⟩, ⟨(-32702423 : ℚ) / 576460752303423488, (32702421 : ℚ) / 576460752303423488⟩], ![⟨(-30295634975 : ℚ) / 1152921504606846976, (30295634557 : ℚ) / 1152921504606846976⟩, ⟨(-960954573 : ℚ) / 576460752303423488, (1921909135 : ℚ) / 1152921504606846976⟩, ⟨(-283041543 : ℚ) / 288230376151711744, (566083087 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state49, box49⟩

end ABCFlow.N0ReturnTangent.Q3
