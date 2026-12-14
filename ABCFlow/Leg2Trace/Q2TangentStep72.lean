/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState73
import ABCFlow.Leg2Data.Q2TangentState72
import ABCFlow.Leg2Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(116422803869505 : ℚ) / 576460752303423488, (266145641325413 : ℚ) / 1152921504606846976⟩, ⟨(-263313638925847 : ℚ) / 1152921504606846976, (-116695823749017 : ℚ) / 576460752303423488⟩, ⟨(9454056655983 : ℚ) / 1152921504606846976, (53957215320125 : ℚ) / 1152921504606846976⟩], ![⟨(1135812640723815 : ℚ) / 1152921504606846976, (676630382705337 : ℚ) / 576460752303423488⟩, ⟨(-1617586202174565 : ℚ) / 1152921504606846976, (-1401774347757539 : ℚ) / 1152921504606846976⟩, ⟨(489589450760259 : ℚ) / 1152921504606846976, (367799180622585 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg2Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
