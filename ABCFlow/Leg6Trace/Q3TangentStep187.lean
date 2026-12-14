/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState188
import ABCFlow.Leg6Data.Q3TangentState187
import ABCFlow.Leg6Trace.Q3Step187

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step187 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step187
  inputBox := box187
  outputBox := box188
  tubeBox := ![![⟨(-895877499294525 : ℚ) / 1152921504606846976, (-738486387886993 : ℚ) / 1152921504606846976⟩, ⟨(-686585776033571 : ℚ) / 1152921504606846976, (-537940672672963 : ℚ) / 1152921504606846976⟩, ⟨(416425679589855 : ℚ) / 576460752303423488, (990667512639819 : ℚ) / 1152921504606846976⟩], ![⟨(2338497889636287 : ℚ) / 1152921504606846976, (2939490231909793 : ℚ) / 1152921504606846976⟩, ⟨(1801828666303805 : ℚ) / 1152921504606846976, (2363105876654381 : ℚ) / 1152921504606846976⟩, ⟨(-804740842602175 : ℚ) / 288230376151711744, (-646568057092005 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step187_accepted : step187.check = true := by
  apply step187.check_of_parts ABCFlow.Leg6Trace.Q3.step187_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
