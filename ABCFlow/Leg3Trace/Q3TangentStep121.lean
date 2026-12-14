/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState122
import ABCFlow.Leg3Data.Q3TangentState121
import ABCFlow.Leg3Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(113591035919783 : ℚ) / 576460752303423488, (67506170940837 : ℚ) / 288230376151711744⟩, ⟨(5644415359863 : ℚ) / 72057594037927936, (34980386749023 : ℚ) / 288230376151711744⟩, ⟨(-175053943319781 : ℚ) / 576460752303423488, (-310690609423807 : ℚ) / 1152921504606846976⟩], ![⟨(1129147503947183 : ℚ) / 1152921504606846976, (1353825475610437 : ℚ) / 1152921504606846976⟩, ⟨(137491622751793 : ℚ) / 288230376151711744, (401167782061769 : ℚ) / 576460752303423488⟩, ⟨(-852091369912389 : ℚ) / 576460752303423488, (-1476232788336943 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg3Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
