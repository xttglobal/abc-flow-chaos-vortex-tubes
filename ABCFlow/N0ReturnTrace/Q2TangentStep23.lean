/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState24
import ABCFlow.N0ReturnData.Q2TangentState23
import ABCFlow.N0ReturnTrace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1821169219249 : ℚ) / 576460752303423488, (2063801782111 : ℚ) / 576460752303423488⟩, ⟨(-567804495707 : ℚ) / 1152921504606846976, (-112845599575 : ℚ) / 288230376151711744⟩, ⟨(1767707052787 : ℚ) / 576460752303423488, (973928596035 : ℚ) / 288230376151711744⟩], ![⟨(-43737120033793 : ℚ) / 1152921504606846976, (-17349562958531 : ℚ) / 576460752303423488⟩, ⟨(-19432018197071 : ℚ) / 36028797018963968, (-297393207473905 : ℚ) / 576460752303423488⟩, ⟨(-581529894263641 : ℚ) / 1152921504606846976, (-556137070244975 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.N0ReturnTrace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
