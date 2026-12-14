/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-1517829 : ℚ) / 144115188075855872, (6071325 : ℚ) / 576460752303423488⟩, ⟨(-2888359 : ℚ) / 576460752303423488, (1444183 : ℚ) / 288230376151711744⟩, ⟨(-972749 : ℚ) / 576460752303423488, (972749 : ℚ) / 576460752303423488⟩], ![⟨(-530233655 : ℚ) / 288230376151711744, (1060467323 : ℚ) / 576460752303423488⟩, ⟨(-872645957 : ℚ) / 1152921504606846976, (872645971 : ℚ) / 1152921504606846976⟩, ⟨(-195734765 : ℚ) / 1152921504606846976, (195734765 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state34, box34⟩

end ABCFlow.N0ReturnTangent.Q1
