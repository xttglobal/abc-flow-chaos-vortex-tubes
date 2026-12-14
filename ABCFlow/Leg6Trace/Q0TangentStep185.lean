/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState186
import ABCFlow.Leg6Data.Q0TangentState185
import ABCFlow.Leg6Trace.Q0Step185

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step185 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step185
  inputBox := box185
  outputBox := box186
  tubeBox := ![![⟨(-681680838454623 : ℚ) / 1152921504606846976, (-554394497392103 : ℚ) / 1152921504606846976⟩, ⟨(-472265616086251 : ℚ) / 1152921504606846976, (-86607538142075 : ℚ) / 288230376151711744⟩, ⟨(659352834076313 : ℚ) / 1152921504606846976, (196865890512487 : ℚ) / 288230376151711744⟩], ![⟨(54867052155891 : ℚ) / 36028797018963968, (2233268390300647 : ℚ) / 1152921504606846976⟩, ⟨(1187370303712313 : ℚ) / 1152921504606846976, (825180968320965 : ℚ) / 576460752303423488⟩, ⟨(-2508058648869781 : ℚ) / 1152921504606846976, (-1995369826402983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step185_accepted : step185.check = true := by
  apply step185.check_of_parts ABCFlow.Leg6Trace.Q0.step185_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
