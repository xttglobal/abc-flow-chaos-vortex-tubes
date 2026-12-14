/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-135500629793 : ℚ) / 1152921504606846976, (67750314389 : ℚ) / 576460752303423488⟩, ⟨(-28479029373 : ℚ) / 576460752303423488, (28479029371 : ℚ) / 576460752303423488⟩, ⟨(-33659721805 : ℚ) / 576460752303423488, (33659721805 : ℚ) / 576460752303423488⟩], ![⟨(-553366374087 : ℚ) / 576460752303423488, (1106732748549 : ℚ) / 1152921504606846976⟩, ⟨(-110529755221 : ℚ) / 288230376151711744, (221059510441 : ℚ) / 576460752303423488⟩, ⟨(-521766557671 : ℚ) / 1152921504606846976, (521766557679 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state82, box82⟩

end ABCFlow.N0ReturnTangent.Q2
