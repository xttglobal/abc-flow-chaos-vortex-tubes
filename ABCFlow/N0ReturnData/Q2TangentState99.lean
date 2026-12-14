/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-714262926087 : ℚ) / 1152921504606846976, (714262922041 : ℚ) / 1152921504606846976⟩, ⟨(-50804216997 : ℚ) / 576460752303423488, (50804216999 : ℚ) / 576460752303423488⟩, ⟨(-17116395491 : ℚ) / 288230376151711744, (17116395491 : ℚ) / 288230376151711744⟩], ![⟨(-5693835927177 : ℚ) / 1152921504606846976, (2846917964347 : ℚ) / 576460752303423488⟩, ⟨(-180741873693 : ℚ) / 288230376151711744, (722967494769 : ℚ) / 1152921504606846976⟩, ⟨(-466921877925 : ℚ) / 1152921504606846976, (116730469481 : ℚ) / 288230376151711744⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state99, box99⟩

end ABCFlow.N0ReturnTangent.Q2
