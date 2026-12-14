/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState62
import ABCFlow.Leg3Data.Q2TangentState61
import ABCFlow.Leg3Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(592023439420069 : ℚ) / 1152921504606846976, (620630024425335 : ℚ) / 1152921504606846976⟩, ⟨(-577066064898133 : ℚ) / 1152921504606846976, (-543404892799411 : ℚ) / 1152921504606846976⟩, ⟨(113923141225383 : ℚ) / 288230376151711744, (14900180659331 : ℚ) / 36028797018963968⟩], ![⟨(3674642836308909 : ℚ) / 1152921504606846976, (964453215138891 : ℚ) / 288230376151711744⟩, ⟨(-2002548367824995 : ℚ) / 576460752303423488, (-1897255106992349 : ℚ) / 576460752303423488⟩, ⟨(746298078197723 : ℚ) / 288230376151711744, (3173257270151775 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg3Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
