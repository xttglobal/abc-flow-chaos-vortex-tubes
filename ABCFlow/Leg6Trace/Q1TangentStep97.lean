/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState98
import ABCFlow.Leg6Data.Q1TangentState97
import ABCFlow.Leg6Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-18956453317197 : ℚ) / 576460752303423488, (-33001388153007 : ℚ) / 1152921504606846976⟩, ⟨(-12203890537233 : ℚ) / 288230376151711744, (-5559895362997 : ℚ) / 144115188075855872⟩, ⟨(-43146626933067 : ℚ) / 576460752303423488, (-41944002792427 : ℚ) / 576460752303423488⟩], ![⟨(56668242733511 : ℚ) / 576460752303423488, (135967774272381 : ℚ) / 1152921504606846976⟩, ⟨(-1079736954689015 : ℚ) / 1152921504606846976, (-1073440718373751 : ℚ) / 1152921504606846976⟩, ⟨(-914087756130573 : ℚ) / 1152921504606846976, (-886865801217473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg6Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
