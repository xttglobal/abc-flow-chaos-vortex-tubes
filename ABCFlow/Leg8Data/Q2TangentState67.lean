/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3757756523 : ℚ) / 288230376151711744, (15031024925 : ℚ) / 1152921504606846976⟩, ⟨(-17108989187 : ℚ) / 1152921504606846976, (17108989177 : ℚ) / 1152921504606846976⟩, ⟨(-15447988313 : ℚ) / 1152921504606846976, (7723994155 : ℚ) / 576460752303423488⟩], ![⟨(-12910272631 : ℚ) / 72057594037927936, (206564361719 : ℚ) / 1152921504606846976⟩, ⟨(-15853174329 : ℚ) / 144115188075855872, (126825394625 : ℚ) / 1152921504606846976⟩, ⟨(-56935514985 : ℚ) / 576460752303423488, (56935514983 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state67, box67⟩

end ABCFlow.Leg8Tangent.Q2
