/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState77
import ABCFlow.N0ReturnData.Q2TangentState76
import ABCFlow.N0ReturnTrace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(42971431403627 : ℚ) / 288230376151711744, (190596585272583 : ℚ) / 1152921504606846976⟩, ⟨(-54140452163679 : ℚ) / 288230376151711744, (-207815186812951 : ℚ) / 1152921504606846976⟩, ⟨(-16716910961579 : ℚ) / 144115188075855872, (-98303289993353 : ℚ) / 1152921504606846976⟩], ![⟨(666322549023503 : ℚ) / 1152921504606846976, (781353094645551 : ℚ) / 1152921504606846976⟩, ⟨(-1113942506971617 : ℚ) / 1152921504606846976, (-1026272014943033 : ℚ) / 1152921504606846976⟩, ⟨(-98075080212729 : ℚ) / 576460752303423488, (-28965667280563 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.N0ReturnTrace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
