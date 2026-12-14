/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState120
import ABCFlow.N0ReturnData.Q1TangentState119
import ABCFlow.N0ReturnTrace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(96326691098047 : ℚ) / 576460752303423488, (114827815378383 : ℚ) / 576460752303423488⟩, ⟨(20025311787343 : ℚ) / 1152921504606846976, (67093915115767 : ℚ) / 1152921504606846976⟩, ⟨(-330364673933995 : ℚ) / 1152921504606846976, (-301127566253113 : ℚ) / 1152921504606846976⟩], ![⟨(854985522509701 : ℚ) / 1152921504606846976, (64055059113595 : ℚ) / 72057594037927936⟩, ⟨(199669998363215 : ℚ) / 1152921504606846976, (407966755782677 : ℚ) / 1152921504606846976⟩, ⟨(-346791265027771 : ℚ) / 288230376151711744, (-1229579336375147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.N0ReturnTrace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
