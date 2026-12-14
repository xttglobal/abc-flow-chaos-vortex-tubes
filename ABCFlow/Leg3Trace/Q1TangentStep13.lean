/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState14
import ABCFlow.Leg3Data.Q1TangentState13
import ABCFlow.Leg3Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(688863121877 : ℚ) / 1152921504606846976, (217482412001 : ℚ) / 288230376151711744⟩, ⟨(-396680352823 : ℚ) / 576460752303423488, (-658589448167 : ℚ) / 1152921504606846976⟩, ⟨(1333835720067 : ℚ) / 1152921504606846976, (1414567295111 : ℚ) / 1152921504606846976⟩], ![⟨(-187651578688027 : ℚ) / 1152921504606846976, (-41044473458791 : ℚ) / 288230376151711744⟩, ⟨(-175494379374935 : ℚ) / 576460752303423488, (-324113998153809 : ℚ) / 1152921504606846976⟩, ⟨(-79004845114673 : ℚ) / 288230376151711744, (-287798140746723 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg3Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
