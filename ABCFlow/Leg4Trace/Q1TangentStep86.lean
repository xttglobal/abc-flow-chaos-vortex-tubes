/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState87
import ABCFlow.Leg4Data.Q1TangentState86
import ABCFlow.Leg4Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(60658583160735 : ℚ) / 1152921504606846976, (77225960895581 : ℚ) / 1152921504606846976⟩, ⟨(-389206104993441 : ℚ) / 1152921504606846976, (-10747583322283 : ℚ) / 36028797018963968⟩, ⟨(-439858632600035 : ℚ) / 1152921504606846976, (-195752803988439 : ℚ) / 576460752303423488⟩], ![⟨(71455719428305 : ℚ) / 576460752303423488, (206538543607921 : ℚ) / 1152921504606846976⟩, ⟨(-1433706211622851 : ℚ) / 1152921504606846976, (-639843870106775 : ℚ) / 576460752303423488⟩, ⟨(-1378834601717293 : ℚ) / 1152921504606846976, (-597495245964309 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg4Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
