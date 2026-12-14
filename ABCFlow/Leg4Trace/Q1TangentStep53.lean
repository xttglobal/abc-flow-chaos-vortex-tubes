/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState54
import ABCFlow.Leg4Data.Q1TangentState53
import ABCFlow.Leg4Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(119820458644545 : ℚ) / 576460752303423488, (69938359919309 : ℚ) / 288230376151711744⟩, ⟨(-227395269412555 : ℚ) / 1152921504606846976, (-191084320870485 : ℚ) / 1152921504606846976⟩, ⟨(180855327731313 : ℚ) / 1152921504606846976, (213114198601377 : ℚ) / 1152921504606846976⟩], ![⟨(79640917591087 : ℚ) / 72057594037927936, (46806420572091 : ℚ) / 36028797018963968⟩, ⟨(-206691523357953 : ℚ) / 144115188075855872, (-1463403995992283 : ℚ) / 1152921504606846976⟩, ⟨(708378531887607 : ℚ) / 1152921504606846976, (926236824522161 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg4Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
