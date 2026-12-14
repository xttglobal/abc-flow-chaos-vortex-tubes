/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState124
import ABCFlow.Leg6Data.Q3TangentState123
import ABCFlow.Leg6Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(-1023368445315285 : ℚ) / 1152921504606846976, (-1003192189675033 : ℚ) / 1152921504606846976⟩, ⟨(900162745670787 : ℚ) / 1152921504606846976, (931274036289165 : ℚ) / 1152921504606846976⟩, ⟨(-761873950894753 : ℚ) / 1152921504606846976, (-732779558600149 : ℚ) / 1152921504606846976⟩], ![⟨(4385583819678631 : ℚ) / 1152921504606846976, (1129558972056419 : ℚ) / 288230376151711744⟩, ⟨(-4822342700894031 : ℚ) / 1152921504606846976, (-586532175380309 : ℚ) / 144115188075855872⟩, ⟨(3638168967244687 : ℚ) / 1152921504606846976, (1878957594621509 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg6Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
