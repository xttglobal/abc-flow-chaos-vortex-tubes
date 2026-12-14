/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState5
import ABCFlow.Leg3Data.Q0TangentState4
import ABCFlow.Leg3Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-601503438179 : ℚ) / 1152921504606846976, (-532825947483 : ℚ) / 1152921504606846976⟩, ⟨(-878476763811 : ℚ) / 576460752303423488, (-862543749179 : ℚ) / 576460752303423488⟩, ⟨(361087220383 : ℚ) / 576460752303423488, (441809838499 : ℚ) / 576460752303423488⟩], ![⟨(-46696305074735 : ℚ) / 144115188075855872, (-182482446337839 : ℚ) / 576460752303423488⟩, ⟨(-57303314815963 : ℚ) / 1152921504606846976, (-9062403076655 : ℚ) / 1152921504606846976⟩, ⟨(-73922458616115 : ℚ) / 1152921504606846976, (-27587919428169 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg3Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
