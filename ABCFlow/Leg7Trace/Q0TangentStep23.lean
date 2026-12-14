/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState24
import ABCFlow.Leg7Data.Q0TangentState23
import ABCFlow.Leg7Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3619827416575 : ℚ) / 1152921504606846976, (1023605197213 : ℚ) / 288230376151711744⟩, ⟨(-286838385147 : ℚ) / 576460752303423488, (-469138520613 : ℚ) / 1152921504606846976⟩, ⟨(3489861981213 : ℚ) / 1152921504606846976, (1922205939807 : ℚ) / 576460752303423488⟩], ![⟨(-43837208649187 : ℚ) / 1152921504606846976, (-34941172227889 : ℚ) / 1152921504606846976⟩, ⟨(-322910299435497 : ℚ) / 576460752303423488, (-38471996916293 : ℚ) / 72057594037927936⟩, ⟨(-152572256653465 : ℚ) / 288230376151711744, (-145490563578331 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg7Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
