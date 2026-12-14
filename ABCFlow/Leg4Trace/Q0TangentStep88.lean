/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState89
import ABCFlow.Leg4Data.Q0TangentState88
import ABCFlow.Leg4Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(10433514427265 : ℚ) / 576460752303423488, (10699344723179 : ℚ) / 288230376151711744⟩, ⟨(-503058589464505 : ℚ) / 1152921504606846976, (-220496145582223 : ℚ) / 576460752303423488⟩, ⟨(-8644443371429 : ℚ) / 18014398509481984, (-492452367727713 : ℚ) / 1152921504606846976⟩], ![⟨(5186970666889 : ℚ) / 1152921504606846976, (40731238144019 : ℚ) / 576460752303423488⟩, ⟨(-112401077995827 : ℚ) / 72057594037927936, (-791580193742619 : ℚ) / 576460752303423488⟩, ⟨(-1771524651722557 : ℚ) / 1152921504606846976, (-772674407952527 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg4Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
