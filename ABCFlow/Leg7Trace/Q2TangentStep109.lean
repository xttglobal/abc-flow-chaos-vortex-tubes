/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState110
import ABCFlow.Leg7Data.Q2TangentState109
import ABCFlow.Leg7Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-13710535539679 : ℚ) / 576460752303423488, (-46746541035 : ℚ) / 72057594037927936⟩, ⟨(-485518972541607 : ℚ) / 1152921504606846976, (-413519084515997 : ℚ) / 1152921504606846976⟩, ⟨(-547420562096111 : ℚ) / 1152921504606846976, (-29723988396573 : ℚ) / 72057594037927936⟩], ![⟨(30651709144637 : ℚ) / 1152921504606846976, (128406350202851 : ℚ) / 1152921504606846976⟩, ⟨(-874892014624375 : ℚ) / 576460752303423488, (-1477525604793821 : ℚ) / 1152921504606846976⟩, ⟨(-477818141439513 : ℚ) / 288230376151711744, (-1653048286591925 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg7Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
