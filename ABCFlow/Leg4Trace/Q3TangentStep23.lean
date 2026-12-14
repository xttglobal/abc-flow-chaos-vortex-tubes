/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState24
import ABCFlow.Leg4Data.Q3TangentState23
import ABCFlow.Leg4Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(92754648245 : ℚ) / 36028797018963968, (3363900478211 : ℚ) / 1152921504606846976⟩, ⟨(-14701170551 : ℚ) / 36028797018963968, (-93796511581 : ℚ) / 288230376151711744⟩, ⟨(1437136502043 : ℚ) / 576460752303423488, (1583964171225 : ℚ) / 576460752303423488⟩], ![⟨(-23345797791969 : ℚ) / 576460752303423488, (-38029532034097 : ℚ) / 1152921504606846976⟩, ⟨(-621291018114795 : ℚ) / 1152921504606846976, (-594365237155957 : ℚ) / 1152921504606846976⟩, ⟨(-292331289872251 : ℚ) / 576460752303423488, (-17468833648603 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg4Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
