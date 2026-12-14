/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState84
import ABCFlow.Leg3Data.Q2TangentState83
import ABCFlow.Leg3Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(76075128651573 : ℚ) / 1152921504606846976, (89229294047353 : ℚ) / 1152921504606846976⟩, ⟨(-291187394993455 : ℚ) / 1152921504606846976, (-260497472940891 : ℚ) / 1152921504606846976⟩, ⟨(-331235066718413 : ℚ) / 1152921504606846976, (-147009721932873 : ℚ) / 576460752303423488⟩], ![⟨(238454983021075 : ℚ) / 1152921504606846976, (75563769005741 : ℚ) / 288230376151711744⟩, ⟨(-1302618579997149 : ℚ) / 1152921504606846976, (-74123945800971 : ℚ) / 72057594037927936⟩, ⟨(-1179954075944089 : ℚ) / 1152921504606846976, (-1012052818168865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg3Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
