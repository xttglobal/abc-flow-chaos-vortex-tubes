/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-7395550705 : ℚ) / 18014398509481984, (236657623187 : ℚ) / 576460752303423488⟩, ⟨(-78262360723 : ℚ) / 1152921504606846976, (19565590185 : ℚ) / 288230376151711744⟩, ⟨(-22881427779 : ℚ) / 576460752303423488, (22881427775 : ℚ) / 576460752303423488⟩], ![⟨(-1909653497171 : ℚ) / 576460752303423488, (1909653498023 : ℚ) / 576460752303423488⟩, ⟨(-603098872785 : ℚ) / 1152921504606846976, (603098872771 : ℚ) / 1152921504606846976⟩, ⟨(-351150126289 : ℚ) / 1152921504606846976, (351150126299 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state91, box91⟩

end ABCFlow.N0ReturnTangent.Q1
