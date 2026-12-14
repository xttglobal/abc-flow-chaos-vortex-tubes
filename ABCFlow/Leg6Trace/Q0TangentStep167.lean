/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState168
import ABCFlow.Leg6Data.Q0TangentState167
import ABCFlow.Leg6Trace.Q0Step167

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step167 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step167
  inputBox := box167
  outputBox := box168
  tubeBox := ![![⟨(1934565389125 : ℚ) / 36028797018963968, (105620965390455 : ℚ) / 1152921504606846976⟩, ⟨(738987822684401 : ℚ) / 1152921504606846976, (433227789127199 : ℚ) / 576460752303423488⟩, ⟨(811821205776039 : ℚ) / 1152921504606846976, (945809721781975 : ℚ) / 1152921504606846976⟩], ![⟨(-9713420316149 : ℚ) / 288230376151711744, (2594614299007 : ℚ) / 36028797018963968⟩, ⟨(-2231675024699435 : ℚ) / 1152921504606846976, (-1880777615317139 : ℚ) / 1152921504606846976⟩, ⟨(-2236786291019049 : ℚ) / 1152921504606846976, (-1882871986594761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step167_accepted : step167.check = true := by
  apply step167.check_of_parts ABCFlow.Leg6Trace.Q0.step167_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
