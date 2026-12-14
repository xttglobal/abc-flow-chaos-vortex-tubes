/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState70
import ABCFlow.Leg7Data.Q0TangentState69
import ABCFlow.Leg7Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(114864689384929 : ℚ) / 288230376151711744, (524093360583105 : ℚ) / 1152921504606846976⟩, ⟨(-253312811875231 : ℚ) / 576460752303423488, (-445567910953435 : ℚ) / 1152921504606846976⟩, ⟨(15014113909879 : ℚ) / 72057594037927936, (311138643216123 : ℚ) / 1152921504606846976⟩], ![⟨(2269723917257955 : ℚ) / 1152921504606846976, (662257932685155 : ℚ) / 288230376151711744⟩, ⟨(-2941592192260693 : ℚ) / 1152921504606846976, (-1282327820729159 : ℚ) / 576460752303423488⟩, ⟨(840623619953805 : ℚ) / 576460752303423488, (1023942952999097 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg7Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
