/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState64
import ABCFlow.N0ReturnData.Q2TangentState63
import ABCFlow.N0ReturnTrace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(652638409613431 : ℚ) / 1152921504606846976, (684275086300073 : ℚ) / 1152921504606846976⟩, ⟨(-80388586422423 : ℚ) / 144115188075855872, (-618902029395745 : ℚ) / 1152921504606846976⟩, ⟨(240899492300859 : ℚ) / 576460752303423488, (516048083713817 : ℚ) / 1152921504606846976⟩], ![⟨(1769987038163441 : ℚ) / 576460752303423488, (467785096434753 : ℚ) / 144115188075855872⟩, ⟨(-3928950611725533 : ℚ) / 1152921504606846976, (-234911976914771 : ℚ) / 72057594037927936⟩, ⟨(2923709032316323 : ℚ) / 1152921504606846976, (3086542800788829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.N0ReturnTrace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
