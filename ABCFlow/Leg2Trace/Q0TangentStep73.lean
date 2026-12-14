/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState74
import ABCFlow.Leg2Data.Q0TangentState73
import ABCFlow.Leg2Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(209160292144923 : ℚ) / 1152921504606846976, (29680231918559 : ℚ) / 144115188075855872⟩, ⟨(-239138463681799 : ℚ) / 1152921504606846976, (-215202140795181 : ℚ) / 1152921504606846976⟩, ⟨(-6951595452539 : ℚ) / 288230376151711744, (6441116161807 : ℚ) / 576460752303423488⟩], ![⟨(976872647613397 : ℚ) / 1152921504606846976, (580773616222977 : ℚ) / 576460752303423488⟩, ⟨(-44760182950843 : ℚ) / 36028797018963968, (-1253565336842037 : ℚ) / 1152921504606846976⟩, ⟨(292404648488973 : ℚ) / 1152921504606846976, (512039710172895 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg2Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
