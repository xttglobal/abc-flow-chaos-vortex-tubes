/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState13
import ABCFlow.Leg2Data.Q1TangentState12
import ABCFlow.Leg2Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(548192074197 : ℚ) / 1152921504606846976, (185053122873 : ℚ) / 288230376151711744⟩, ⟨(-994248023183 : ℚ) / 1152921504606846976, (-838675552835 : ℚ) / 1152921504606846976⟩, ⟨(682200508761 : ℚ) / 576460752303423488, (179196491509 : ℚ) / 144115188075855872⟩], ![⟨(-210862691468829 : ℚ) / 1152921504606846976, (-92893190627469 : ℚ) / 576460752303423488⟩, ⟨(-324673213593925 : ℚ) / 1152921504606846976, (-297109256132043 : ℚ) / 1152921504606846976⟩, ⟨(-144038343547649 : ℚ) / 576460752303423488, (-259528612917115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg2Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
