/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState28
import ABCFlow.Leg7Data.Q3TangentState27
import ABCFlow.Leg7Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(744088622569 : ℚ) / 144115188075855872, (3384151387529 : ℚ) / 576460752303423488⟩, ⟨(-759438672397 : ℚ) / 576460752303423488, (-591647824879 : ℚ) / 576460752303423488⟩, ⟨(1291041098785 : ℚ) / 288230376151711744, (357325706045 : ℚ) / 72057594037927936⟩], ![⟨(-12194308116823 : ℚ) / 1152921504606846976, (-4558703527585 : ℚ) / 1152921504606846976⟩, ⟨(-377460381125495 : ℚ) / 576460752303423488, (-182006064505359 : ℚ) / 288230376151711744⟩, ⟨(-706268431571149 : ℚ) / 1152921504606846976, (-682903740102571 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg7Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
