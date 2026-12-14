/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState154
import ABCFlow.Leg6Data.Q3TangentState153
import ABCFlow.Leg6Trace.Q3Step153

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step153 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step153
  inputBox := box153
  outputBox := box154
  tubeBox := ![![⟨(210124001939089 : ℚ) / 1152921504606846976, (269885745690163 : ℚ) / 1152921504606846976⟩, ⟨(1510962682452713 : ℚ) / 1152921504606846976, (105093975588105 : ℚ) / 72057594037927936⟩, ⟨(1575803548653827 : ℚ) / 1152921504606846976, (870575170848751 : ℚ) / 576460752303423488⟩], ![⟨(-23103742015147 : ℚ) / 36028797018963968, (-605080884779485 : ℚ) / 1152921504606846976⟩, ⟨(-4279395494708841 : ℚ) / 1152921504606846976, (-1902306088728125 : ℚ) / 576460752303423488⟩, ⟨(-256817332157897 : ℚ) / 72057594037927936, (-1815324375536763 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step153_accepted : step153.check = true := by
  apply step153.check_of_parts ABCFlow.Leg6Trace.Q3.step153_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
