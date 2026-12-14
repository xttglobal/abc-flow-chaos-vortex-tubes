/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState164
import ABCFlow.Leg6Data.Q1TangentState163
import ABCFlow.Leg6Trace.Q1Step163

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step163 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step163
  inputBox := box163
  outputBox := box164
  tubeBox := ![![⟨(111644539739617 : ℚ) / 576460752303423488, (273600805930695 : ℚ) / 1152921504606846976⟩, ⟨(1231074024116425 : ℚ) / 1152921504606846976, (1403625358191515 : ℚ) / 1152921504606846976⟩, ⟨(1329911402146065 : ℚ) / 1152921504606846976, (1506663884769031 : ℚ) / 1152921504606846976⟩], ![⟨(-482270116001107 : ℚ) / 1152921504606846976, (-329970719068079 : ℚ) / 1152921504606846976⟩, ⟨(-3563186433791447 : ℚ) / 1152921504606846976, (-3089513425399227 : ℚ) / 1152921504606846976⟩, ⟨(-447379320701365 : ℚ) / 144115188075855872, (-3100407750365693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step163_accepted : step163.check = true := by
  apply step163.check_of_parts ABCFlow.Leg6Trace.Q1.step163_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
