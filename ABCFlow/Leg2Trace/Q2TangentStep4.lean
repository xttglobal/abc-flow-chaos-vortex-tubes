/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState5
import ABCFlow.Leg2Data.Q2TangentState4
import ABCFlow.Leg2Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-80722458149 : ℚ) / 144115188075855872, (-572013416533 : ℚ) / 1152921504606846976⟩, ⟨(-943697808475 : ℚ) / 576460752303423488, (-1853213971851 : ℚ) / 1152921504606846976⟩, ⟨(387900334719 : ℚ) / 576460752303423488, (474619345253 : ℚ) / 576460752303423488⟩], ![⟨(-373595367906287 : ℚ) / 1152921504606846976, (-91244747233435 : ℚ) / 288230376151711744⟩, ⟨(-28713674476965 : ℚ) / 576460752303423488, (-9187648777105 : ℚ) / 1152921504606846976⟩, ⟨(-73926761868927 : ℚ) / 1152921504606846976, (-55178436671871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg2Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
