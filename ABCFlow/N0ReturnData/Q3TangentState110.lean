/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-42539362723 : ℚ) / 144115188075855872, (340314902113 : ℚ) / 1152921504606846976⟩, ⟨(-348468930345 : ℚ) / 1152921504606846976, (348468930355 : ℚ) / 1152921504606846976⟩, ⟨(-157551077639 : ℚ) / 576460752303423488, (39387769409 : ℚ) / 144115188075855872⟩], ![⟨(-2530070529321 : ℚ) / 1152921504606846976, (1265035264143 : ℚ) / 576460752303423488⟩, ⟨(-574403154995 : ℚ) / 288230376151711744, (287201577497 : ℚ) / 144115188075855872⟩, ⟨(-993469418869 : ℚ) / 576460752303423488, (1986938837735 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state110, box110⟩

end ABCFlow.N0ReturnTangent.Q3
