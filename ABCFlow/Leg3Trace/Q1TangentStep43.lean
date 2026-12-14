/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState44
import ABCFlow.Leg3Data.Q1TangentState43
import ABCFlow.Leg3Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(52204546905735 : ℚ) / 1152921504606846976, (30532122379801 : ℚ) / 576460752303423488⟩, ⟨(-39509972933261 : ℚ) / 1152921504606846976, (-32754902236829 : ℚ) / 1152921504606846976⟩, ⟨(35863974400663 : ℚ) / 1152921504606846976, (10542769869963 : ℚ) / 288230376151711744⟩], ![⟨(73918413944217 : ℚ) / 288230376151711744, (351214294981783 : ℚ) / 1152921504606846976⟩, ⟨(-213342605289291 : ℚ) / 288230376151711744, (-104054344081311 : ℚ) / 144115188075855872⟩, ⟨(-95398764990331 : ℚ) / 288230376151711744, (-313816246302751 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg3Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
