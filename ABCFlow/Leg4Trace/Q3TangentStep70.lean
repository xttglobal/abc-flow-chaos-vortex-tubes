/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState71
import ABCFlow.Leg4Data.Q3TangentState70
import ABCFlow.Leg4Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(178051450806035 : ℚ) / 576460752303423488, (51204415845593 : ℚ) / 144115188075855872⟩, ⟨(-399531567224993 : ℚ) / 1152921504606846976, (-348518498286331 : ℚ) / 1152921504606846976⟩, ⟨(170470142623435 : ℚ) / 1152921504606846976, (230845238967961 : ℚ) / 1152921504606846976⟩], ![⟨(1771380681404799 : ℚ) / 1152921504606846976, (2091212328151597 : ℚ) / 1152921504606846976⟩, ⟨(-2340043220880287 : ℚ) / 1152921504606846976, (-2018212286766145 : ℚ) / 1152921504606846976⟩, ⟨(1283612240663769 : ℚ) / 1152921504606846976, (1603606121905871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg4Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
