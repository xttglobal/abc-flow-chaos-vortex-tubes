/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState107
import ABCFlow.N0ReturnData.Q2TangentState106
import ABCFlow.N0ReturnTrace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-68035459143803 : ℚ) / 1152921504606846976, (-20359197448775 : ℚ) / 576460752303423488⟩, ⟨(-136486914530685 : ℚ) / 288230376151711744, (-234110665263801 : ℚ) / 576460752303423488⟩, ⟨(-602227566271637 : ℚ) / 1152921504606846976, (-521727461800921 : ℚ) / 1152921504606846976⟩], ![⟨(-32938013329319 : ℚ) / 288230376151711744, (-29396841593669 : ℚ) / 1152921504606846976⟩, ⟨(-1991680825987027 : ℚ) / 1152921504606846976, (-849488856672287 : ℚ) / 576460752303423488⟩, ⟨(-2124946469376097 : ℚ) / 1152921504606846976, (-1832113782672719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.N0ReturnTrace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
