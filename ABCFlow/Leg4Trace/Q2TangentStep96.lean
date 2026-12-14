/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState97
import ABCFlow.Leg4Data.Q2TangentState96
import ABCFlow.Leg4Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-218903288181893 : ℚ) / 1152921504606846976, (-186897320167957 : ℚ) / 1152921504606846976⟩, ⟨(-1190857019719041 : ℚ) / 1152921504606846976, (-34349808019571 : ℚ) / 36028797018963968⟩, ⟨(-1224458464680923 : ℚ) / 1152921504606846976, (-565979465851633 : ℚ) / 576460752303423488⟩], ![⟨(-748126338728947 : ℚ) / 1152921504606846976, (-646110557535693 : ℚ) / 1152921504606846976⟩, ⟨(-4144643717949325 : ℚ) / 1152921504606846976, (-951347145348601 : ℚ) / 288230376151711744⟩, ⟨(-2068215842813961 : ℚ) / 576460752303423488, (-946596228032575 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg4Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
