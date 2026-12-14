/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState164
import ABCFlow.Leg6Data.Q2TangentState163
import ABCFlow.Leg6Trace.Q2Step163

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step163 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step163
  inputBox := box163
  outputBox := box164
  tubeBox := ![![⟨(111920175276869 : ℚ) / 576460752303423488, (137092359752775 : ℚ) / 576460752303423488⟩, ⟨(77064451749619 : ℚ) / 72057594037927936, (351424368485679 : ℚ) / 288230376151711744⟩, ⟨(1331995418627833 : ℚ) / 1152921504606846976, (377208945181601 : ℚ) / 288230376151711744⟩], ![⟨(-485375729905079 : ℚ) / 1152921504606846976, (-166275124688991 : ℚ) / 576460752303423488⟩, ⟨(-3577514209249269 : ℚ) / 1152921504606846976, (-3102252142897207 : ℚ) / 1152921504606846976⟩, ⟨(-3593881775169947 : ℚ) / 1152921504606846976, (-1556848655803401 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step163_accepted : step163.check = true := by
  apply step163.check_of_parts ABCFlow.Leg6Trace.Q2.step163_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
