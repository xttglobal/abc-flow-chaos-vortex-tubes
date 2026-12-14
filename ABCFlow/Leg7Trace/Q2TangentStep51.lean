/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState52
import ABCFlow.Leg7Data.Q2TangentState51
import ABCFlow.Leg7Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(202754055019101 : ℚ) / 1152921504606846976, (237467836011375 : ℚ) / 1152921504606846976⟩, ⟨(-182604773863643 : ℚ) / 1152921504606846976, (-152567527336433 : ℚ) / 1152921504606846976⟩, ⟨(146852413344475 : ℚ) / 1152921504606846976, (173747745273359 : ℚ) / 1152921504606846976⟩], ![⟨(1058071694699741 : ℚ) / 1152921504606846976, (39018988756695 : ℚ) / 36028797018963968⟩, ⟨(-750780469462513 : ℚ) / 576460752303423488, (-677172198877613 : ℚ) / 576460752303423488⟩, ⟨(374130966216071 : ℚ) / 1152921504606846976, (281453649844205 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg7Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
