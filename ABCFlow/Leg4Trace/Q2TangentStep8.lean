/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState9
import ABCFlow.Leg4Data.Q2TangentState8
import ABCFlow.Leg4Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-41437509397 : ℚ) / 288230376151711744, (-3194306931 : ℚ) / 288230376151711744⟩, ⟨(-1407113918133 : ℚ) / 1152921504606846976, (-1276940469491 : ℚ) / 1152921504606846976⟩, ⟨(1027236814739 : ℚ) / 1152921504606846976, (16839208819 : ℚ) / 18014398509481984⟩], ![⟨(-311272479538725 : ℚ) / 1152921504606846976, (-286251991849159 : ℚ) / 1152921504606846976⟩, ⟨(-210909693957889 : ℚ) / 1152921504606846976, (-21761442252385 : ℚ) / 144115188075855872⟩, ⟨(-175258212776771 : ℚ) / 1152921504606846976, (-147046701585881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg4Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
