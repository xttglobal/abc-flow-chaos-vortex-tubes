/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState128
import ABCFlow.Leg4Data.Q2TangentState127
import ABCFlow.Leg4Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(526885046059777 : ℚ) / 1152921504606846976, (617457324027243 : ℚ) / 1152921504606846976⟩, ⟨(195767220633697 : ℚ) / 576460752303423488, (239520960286183 : ℚ) / 576460752303423488⟩, ⟨(-700922784919439 : ℚ) / 1152921504606846976, (-305739213225697 : ℚ) / 576460752303423488⟩], ![⟨(2146909997480587 : ℚ) / 1152921504606846976, (2558488877168949 : ℚ) / 1152921504606846976⟩, ⟨(1680222251812059 : ℚ) / 1152921504606846976, (517987321829289 : ℚ) / 288230376151711744⟩, ⟨(-2913347672812845 : ℚ) / 1152921504606846976, (-77842468100855 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg4Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
