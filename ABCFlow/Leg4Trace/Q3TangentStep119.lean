/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState120
import ABCFlow.Leg4Data.Q3TangentState119
import ABCFlow.Leg4Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(154521584793741 : ℚ) / 1152921504606846976, (92530200620657 : ℚ) / 576460752303423488⟩, ⟨(-1428305111463 : ℚ) / 36028797018963968, (-1695443383025 : ℚ) / 1152921504606846976⟩, ⟨(-310204866464473 : ℚ) / 1152921504606846976, (-36631346281887 : ℚ) / 144115188075855872⟩], ![⟨(653613931949433 : ℚ) / 1152921504606846976, (787552773092953 : ℚ) / 1152921504606846976⟩, ⟨(-85101945723389 : ℚ) / 1152921504606846976, (98870548197351 : ℚ) / 1152921504606846976⟩, ⟨(-602571834820667 : ℚ) / 576460752303423488, (-276227718485465 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg4Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
