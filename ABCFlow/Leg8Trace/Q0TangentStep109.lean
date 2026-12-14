/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState110
import ABCFlow.Leg8Data.Q0TangentState109
import ABCFlow.Leg8Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-3768723584517 : ℚ) / 1152921504606846976, (4795448903459 : ℚ) / 288230376151711744⟩, ⟨(-199080828758719 : ℚ) / 576460752303423488, (-337964374073203 : ℚ) / 1152921504606846976⟩, ⟨(-461195922023873 : ℚ) / 1152921504606846976, (-100958991705951 : ℚ) / 288230376151711744⟩], ![⟨(25278179752313 : ℚ) / 288230376151711744, (90009400765137 : ℚ) / 576460752303423488⟩, ⟨(-169280068150941 : ℚ) / 144115188075855872, (-35554172462527 : ℚ) / 36028797018963968⟩, ⟨(-767543645062761 : ℚ) / 576460752303423488, (-1342444837413123 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg8Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
