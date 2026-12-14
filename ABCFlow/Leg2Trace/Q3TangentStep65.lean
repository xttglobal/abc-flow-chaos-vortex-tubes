/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState66
import ABCFlow.Leg2Data.Q3TangentState65
import ABCFlow.Leg2Trace.Q3Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(261099161970307 : ℚ) / 576460752303423488, (286594568744605 : ℚ) / 576460752303423488⟩, ⟨(-273645308753275 : ℚ) / 576460752303423488, (-250555998742781 : ℚ) / 576460752303423488⟩, ⟨(44676306306261 : ℚ) / 144115188075855872, (102761387224929 : ℚ) / 288230376151711744⟩], ![⟨(2992632740270959 : ℚ) / 1152921504606846976, (3326943243944413 : ℚ) / 1152921504606846976⟩, ⟨(-1783183311648265 : ℚ) / 576460752303423488, (-202967678430525 : ℚ) / 72057594037927936⟩, ⟨(2432951826607117 : ℚ) / 1152921504606846976, (2735577385520789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg2Trace.Q3.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
