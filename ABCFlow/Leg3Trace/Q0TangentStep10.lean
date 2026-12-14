/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState11
import ABCFlow.Leg3Data.Q0TangentState10
import ABCFlow.Leg3Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(78538276595 : ℚ) / 576460752303423488, (333524422575 : ℚ) / 1152921504606846976⟩, ⟨(-606506821185 : ℚ) / 576460752303423488, (-531100537937 : ℚ) / 576460752303423488⟩, ⟨(1178981868809 : ℚ) / 1152921504606846976, (609952875595 : ℚ) / 576460752303423488⟩], ![⟨(-32618946555319 : ℚ) / 144115188075855872, (-58682407628823 : ℚ) / 288230376151711744⟩, ⟨(-270823765338673 : ℚ) / 1152921504606846976, (-240026290290515 : ℚ) / 1152921504606846976⟩, ⟨(-57853259393551 : ℚ) / 288230376151711744, (-202560574560833 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg3Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
