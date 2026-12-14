/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState182
import ABCFlow.Leg6Data.Q2TangentState181
import ABCFlow.Leg6Trace.Q2Step181

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step181 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step181
  inputBox := box181
  outputBox := box182
  tubeBox := ![![⟨(-11683024940969 : ℚ) / 36028797018963968, (-75135138335607 : ℚ) / 288230376151711744⟩, ⟨(-126964813771535 : ℚ) / 1152921504606846976, (-45316053721015 : ℚ) / 1152921504606846976⟩, ⟨(444425047397095 : ℚ) / 1152921504606846976, (254149649164207 : ℚ) / 576460752303423488⟩], ![⟨(995082529050225 : ℚ) / 1152921504606846976, (1268056672384803 : ℚ) / 1152921504606846976⟩, ⟨(253517479246509 : ℚ) / 1152921504606846976, (539254079043249 : ℚ) / 1152921504606846976⟩, ⟨(-1541809552877345 : ℚ) / 1152921504606846976, (-632345726330503 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step181_accepted : step181.check = true := by
  apply step181.check_of_parts ABCFlow.Leg6Trace.Q2.step181_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
