/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState37
import ABCFlow.Leg2Data.Q3TangentState36
import ABCFlow.Leg2Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(2428508979277 : ℚ) / 144115188075855872, (1407050320283 : ℚ) / 72057594037927936⟩, ⟨(-5546243662337 : ℚ) / 576460752303423488, (-9063241795071 : ℚ) / 1152921504606846976⟩, ⟨(857481233505 : ℚ) / 72057594037927936, (1963357667211 : ℚ) / 144115188075855872⟩], ![⟨(85849378752127 : ℚ) / 1152921504606846976, (104854534025653 : ℚ) / 1152921504606846976⟩, ⟨(-400942589032423 : ℚ) / 576460752303423488, (-797379025078653 : ℚ) / 1152921504606846976⟩, ⟨(-655446336536219 : ℚ) / 1152921504606846976, (-633451859997929 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg2Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
