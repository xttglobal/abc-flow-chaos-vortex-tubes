/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState23
import ABCFlow.Leg3Data.Q1TangentState22
import ABCFlow.Leg3Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1393166827897 : ℚ) / 576460752303423488, (1578143993621 : ℚ) / 576460752303423488⟩, ⟨(-392041746625 : ℚ) / 1152921504606846976, (-163322175803 : ℚ) / 576460752303423488⟩, ⟨(2782507109281 : ℚ) / 1152921504606846976, (1531475321359 : ℚ) / 576460752303423488⟩], ![⟨(-53118304377905 : ℚ) / 1152921504606846976, (-21702224293425 : ℚ) / 576460752303423488⟩, ⟨(-297678822189907 : ℚ) / 576460752303423488, (-567901144852461 : ℚ) / 1152921504606846976⟩, ⟨(-69670997143783 : ℚ) / 144115188075855872, (-531200861858507 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg3Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
