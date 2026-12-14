/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState13
import ABCFlow.Leg4Data.Q3TangentState12
import ABCFlow.Leg4Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(239110482829 : ℚ) / 576460752303423488, (646556035311 : ℚ) / 1152921504606846976⟩, ⟨(-873637718325 : ℚ) / 1152921504606846976, (-184471349737 : ℚ) / 288230376151711744⟩, ⟨(1190561755569 : ℚ) / 1152921504606846976, (1250831024587 : ℚ) / 1152921504606846976⟩], ![⟨(-52809814913789 : ℚ) / 288230376151711744, (-186310381521669 : ℚ) / 1152921504606846976⟩, ⟨(-162076919306939 : ℚ) / 576460752303423488, (-296457302884999 : ℚ) / 1152921504606846976⟩, ⟨(-289341500438305 : ℚ) / 1152921504606846976, (-130369937702839 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg4Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
