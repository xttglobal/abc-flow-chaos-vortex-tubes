/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState13
import ABCFlow.Leg3Data.Q3TangentState12
import ABCFlow.Leg3Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(510107607219 : ℚ) / 1152921504606846976, (688854922551 : ℚ) / 1152921504606846976⟩, ⟨(-463018141411 : ℚ) / 576460752303423488, (-195322105279 : ℚ) / 288230376151711744⟩, ⟨(1269452611089 : ℚ) / 1152921504606846976, (1333779287857 : ℚ) / 1152921504606846976⟩], ![⟨(-52713715372899 : ℚ) / 288230376151711744, (-92895639771185 : ℚ) / 576460752303423488⟩, ⟨(-81159562716351 : ℚ) / 288230376151711744, (-148526635001395 : ℚ) / 576460752303423488⟩, ⟨(-288294854200493 : ℚ) / 1152921504606846976, (-64934893504147 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg3Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
