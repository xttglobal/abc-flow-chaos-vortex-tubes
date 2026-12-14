/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState9
import ABCFlow.N0ReturnData.Q1TangentState8
import ABCFlow.N0ReturnTrace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-200124263509 : ℚ) / 1152921504606846976, (-1582308771 : ℚ) / 144115188075855872⟩, ⟨(-215749130893 : ℚ) / 144115188075855872, (-391405825183 : ℚ) / 288230376151711744⟩, ⟨(1264265225905 : ℚ) / 1152921504606846976, (1326658381853 : ℚ) / 1152921504606846976⟩], ![⟨(-311413171525981 : ℚ) / 1152921504606846976, (-286265513523343 : ℚ) / 1152921504606846976⟩, ⟨(-211948714106075 : ℚ) / 1152921504606846976, (-175226683084781 : ℚ) / 1152921504606846976⟩, ⟨(-5446277192341 : ℚ) / 36028797018963968, (-36527191886711 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.N0ReturnTrace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
