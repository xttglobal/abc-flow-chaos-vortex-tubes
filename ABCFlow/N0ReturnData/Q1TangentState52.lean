/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-712436441 : ℚ) / 1152921504606846976, (712436811 : ℚ) / 1152921504606846976⟩, ⟨(-47326729 : ℚ) / 288230376151711744, (94653461 : ℚ) / 576460752303423488⟩, ⟨(-82452849 : ℚ) / 576460752303423488, (164905697 : ℚ) / 1152921504606846976⟩], ![⟨(-50305104871 : ℚ) / 1152921504606846976, (50305105357 : ℚ) / 1152921504606846976⟩, ⟨(-1532883493 : ℚ) / 576460752303423488, (3065766991 : ℚ) / 1152921504606846976⟩, ⟨(-2144714567 : ℚ) / 1152921504606846976, (268089321 : ℚ) / 144115188075855872⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state52, box52⟩

end ABCFlow.N0ReturnTangent.Q1
