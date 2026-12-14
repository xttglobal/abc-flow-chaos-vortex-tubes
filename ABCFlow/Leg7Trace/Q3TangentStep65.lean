/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState66
import ABCFlow.Leg7Data.Q3TangentState65
import ABCFlow.Leg7Trace.Q3Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(351024515386531 : ℚ) / 576460752303423488, (753102958870179 : ℚ) / 1152921504606846976⟩, ⟨(-356910349024721 : ℚ) / 576460752303423488, (-670278552386183 : ℚ) / 1152921504606846976⟩, ⟨(252425151036295 : ℚ) / 576460752303423488, (69800859731615 : ℚ) / 144115188075855872⟩], ![⟨(3701485968506127 : ℚ) / 1152921504606846976, (2006037890286197 : ℚ) / 576460752303423488⟩, ⟨(-4246119808325187 : ℚ) / 1152921504606846976, (-3964212051627745 : ℚ) / 1152921504606846976⟩, ⟨(1520354677663219 : ℚ) / 576460752303423488, (3307993892373487 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg7Trace.Q3.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
