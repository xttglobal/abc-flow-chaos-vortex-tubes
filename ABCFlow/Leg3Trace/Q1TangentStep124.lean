/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState125
import ABCFlow.Leg3Data.Q1TangentState124
import ABCFlow.Leg3Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(359844493788347 : ℚ) / 1152921504606846976, (424911793507839 : ℚ) / 1152921504606846976⟩, ⟨(59995295816589 : ℚ) / 288230376151711744, (153132618967931 : ℚ) / 576460752303423488⟩, ⟨(-248186968753663 : ℚ) / 576460752303423488, (-13503148592243 : ℚ) / 36028797018963968⟩], ![⟨(882923122520347 : ℚ) / 576460752303423488, (2109338083720973 : ℚ) / 1152921504606846976⟩, ⟨(318981009544275 : ℚ) / 288230376151711744, (405046279956991 : ℚ) / 288230376151711744⟩, ⟨(-307146386508759 : ℚ) / 144115188075855872, (-2100445640803781 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg3Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
