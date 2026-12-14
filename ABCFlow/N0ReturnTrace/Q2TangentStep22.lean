/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState23
import ABCFlow.N0ReturnData.Q2TangentState22
import ABCFlow.N0ReturnTrace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1608099973261 : ℚ) / 576460752303423488, (3643102580717 : ℚ) / 1152921504606846976⟩, ⟨(-112895311225 : ℚ) / 288230376151711744, (-376278388583 : ℚ) / 1152921504606846976⟩, ⟨(401556738479 : ℚ) / 144115188075855872, (884032713551 : ℚ) / 288230376151711744⟩], ![⟨(-26396286646745 : ℚ) / 576460752303423488, (-43039628974173 : ℚ) / 1152921504606846976⟩, ⟨(-297841109856039 : ℚ) / 576460752303423488, (-284088956380631 : ℚ) / 576460752303423488⟩, ⟨(-557356732246829 : ℚ) / 1152921504606846976, (-33199032134899 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.N0ReturnTrace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
