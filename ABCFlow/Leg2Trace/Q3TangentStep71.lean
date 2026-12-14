/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState72
import ABCFlow.Leg2Data.Q3TangentState71
import ABCFlow.Leg2Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(130292621852995 : ℚ) / 576460752303423488, (299228465785197 : ℚ) / 1152921504606846976⟩, ⟨(-292874879809691 : ℚ) / 1152921504606846976, (-64235932329031 : ℚ) / 288230376151711744⟩, ⟨(24867563225213 : ℚ) / 576460752303423488, (98258596892471 : ℚ) / 1152921504606846976⟩], ![⟨(1318298920106205 : ℚ) / 1152921504606846976, (785109943374445 : ℚ) / 576460752303423488⟩, ⟨(-1832196786775861 : ℚ) / 1152921504606846976, (-12336056365731 : ℚ) / 9007199254740992⟩, ⟨(708510720532553 : ℚ) / 1152921504606846976, (490615781604477 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg2Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
