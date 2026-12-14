/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState23
import ABCFlow.Leg4Data.Q2TangentState22
import ABCFlow.Leg4Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(2621066039279 : ℚ) / 1152921504606846976, (742327782465 : ℚ) / 288230376151711744⟩, ⟨(-375451422393 : ℚ) / 1152921504606846976, (-313620758383 : ℚ) / 1152921504606846976⟩, ⟨(1305808631713 : ℚ) / 576460752303423488, (1437697213151 : ℚ) / 576460752303423488⟩], ![⟨(-27707322974643 : ℚ) / 576460752303423488, (-45993725678013 : ℚ) / 1152921504606846976⟩, ⟨(-595136563233529 : ℚ) / 1152921504606846976, (-567729203455857 : ℚ) / 1152921504606846976⟩, ⟨(-560037303995177 : ℚ) / 1152921504606846976, (-266821326898815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg4Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
