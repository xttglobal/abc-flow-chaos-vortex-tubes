/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState17
import ABCFlow.N0ReturnData.Q0TangentState16
import ABCFlow.N0ReturnTrace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1440881872671 : ℚ) / 1152921504606846976, (1675945822271 : ℚ) / 1152921504606846976⟩, ⟨(-137323551677 : ℚ) / 288230376151711744, (-221782398131 : ℚ) / 576460752303423488⟩, ⟨(1882913406665 : ℚ) / 1152921504606846976, (510428046609 : ℚ) / 288230376151711744⟩], ![⟨(-128583280310921 : ℚ) / 1152921504606846976, (-110788964364259 : ℚ) / 1152921504606846976⟩, ⟨(-6738515736459 : ℚ) / 18014398509481984, (-25261396809103 : ℚ) / 72057594037927936⟩, ⟨(-199041425012649 : ℚ) / 576460752303423488, (-46324158433909 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.N0ReturnTrace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
