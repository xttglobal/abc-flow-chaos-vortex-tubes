/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-174027706869 : ℚ) / 288230376151711744, (348055413861 : ℚ) / 576460752303423488⟩, ⟨(-40461729117 : ℚ) / 576460752303423488, (10115432279 : ℚ) / 144115188075855872⟩, ⟨(-58562944777 : ℚ) / 1152921504606846976, (58562944779 : ℚ) / 1152921504606846976⟩], ![⟨(-2967575179867 : ℚ) / 576460752303423488, (5935150360299 : ℚ) / 1152921504606846976⟩, ⟨(-40597901013 : ℚ) / 72057594037927936, (324783208109 : ℚ) / 576460752303423488⟩, ⟨(-464971310323 : ℚ) / 1152921504606846976, (232485655159 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state96, box96⟩

end ABCFlow.Leg4Tangent.Q2
