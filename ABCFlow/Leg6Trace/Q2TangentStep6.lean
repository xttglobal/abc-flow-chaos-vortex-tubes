/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState7
import ABCFlow.Leg6Data.Q2TangentState6
import ABCFlow.Leg6Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-13678449138689 : ℚ) / 1152921504606846976, (-6636701254245 : ℚ) / 576460752303423488⟩, ⟨(-4519383650713 : ℚ) / 576460752303423488, (-7836724830601 : ℚ) / 1152921504606846976⟩, ⟨(1336982200359 : ℚ) / 1152921504606846976, (366219224039 : ℚ) / 288230376151711744⟩], ![⟨(-23074967790137 : ℚ) / 1152921504606846976, (-17520807817617 : ℚ) / 1152921504606846976⟩, ⟨(28055236030195 : ℚ) / 288230376151711744, (29195566490079 : ℚ) / 288230376151711744⟩, ⟨(20330547695511 : ℚ) / 288230376151711744, (96854391364717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg6Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
