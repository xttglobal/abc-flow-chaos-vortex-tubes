/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-630780906503 : ℚ) / 576460752303423488, (630780906623 : ℚ) / 576460752303423488⟩, ⟨(-886876813867 : ℚ) / 1152921504606846976, (221719203467 : ℚ) / 288230376151711744⟩, ⟨(-185253494351 : ℚ) / 576460752303423488, (46313373587 : ℚ) / 144115188075855872⟩], ![⟨(-8335108062965 : ℚ) / 1152921504606846976, (1041888507777 : ℚ) / 144115188075855872⟩, ⟨(-1420380676563 : ℚ) / 288230376151711744, (2840761353123 : ℚ) / 576460752303423488⟩, ⟨(-1166129230127 : ℚ) / 576460752303423488, (2332258460251 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state117, box117⟩

end ABCFlow.N0ReturnTangent.Q3
