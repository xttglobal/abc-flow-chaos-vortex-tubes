/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState79
import ABCFlow.Leg4Data.Q1TangentState78
import ABCFlow.Leg4Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(155913821453061 : ℚ) / 1152921504606846976, (86013328093519 : ℚ) / 576460752303423488⟩, ⟨(-206310889098983 : ℚ) / 1152921504606846976, (-200877680313877 : ℚ) / 1152921504606846976⟩, ⟨(-36291045414215 : ℚ) / 288230376151711744, (-55949330063849 : ℚ) / 576460752303423488⟩], ![⟨(289801207482197 : ℚ) / 576460752303423488, (677963428077529 : ℚ) / 1152921504606846976⟩, ⟨(-501802392349709 : ℚ) / 576460752303423488, (-467068057485327 : ℚ) / 576460752303423488⟩, ⟨(-249132071766025 : ℚ) / 1152921504606846976, (-48770738848949 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg4Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
