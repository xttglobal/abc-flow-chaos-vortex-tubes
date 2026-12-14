/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState123
import ABCFlow.N0ReturnData.Q1TangentState122
import ABCFlow.N0ReturnTrace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(153000910012299 : ℚ) / 576460752303423488, (181897791304897 : ℚ) / 576460752303423488⟩, ⟨(160801280362975 : ℚ) / 1152921504606846976, (56052864092989 : ℚ) / 288230376151711744⟩, ⟨(-449298361584813 : ℚ) / 1152921504606846976, (-393339315456965 : ℚ) / 1152921504606846976⟩], ![⟨(669523251916517 : ℚ) / 576460752303423488, (1608024426667101 : ℚ) / 1152921504606846976⟩, ⟨(803995051593019 : ℚ) / 1152921504606846976, (273146265856803 : ℚ) / 288230376151711744⟩, ⟨(-1953265698749601 : ℚ) / 1152921504606846976, (-209093755537367 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.N0ReturnTrace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
