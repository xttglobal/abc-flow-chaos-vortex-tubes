/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState32
import ABCFlow.N0ReturnData.Q0TangentState31
import ABCFlow.N0ReturnTrace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10296014091123 : ℚ) / 1152921504606846976, (2955649714131 : ℚ) / 288230376151711744⟩, ⟨(-4172251150063 : ℚ) / 1152921504606846976, (-1660373623157 : ℚ) / 576460752303423488⟩, ⟨(4013800459039 : ℚ) / 576460752303423488, (4498888359589 : ℚ) / 576460752303423488⟩], ![⟨(21718239416289 : ℚ) / 1152921504606846976, (31845738922603 : ℚ) / 1152921504606846976⟩, ⟨(-24157508428149 : ℚ) / 36028797018963968, (-758683171199907 : ℚ) / 1152921504606846976⟩, ⟨(-173098243648769 : ℚ) / 288230376151711744, (-685625030929825 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.N0ReturnTrace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
