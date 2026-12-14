/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState17
import ABCFlow.Leg3Data.Q2TangentState16
import ABCFlow.Leg3Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(623845653885 : ℚ) / 576460752303423488, (725624432893 : ℚ) / 576460752303423488⟩, ⟨(-119087710585 : ℚ) / 288230376151711744, (-384831047777 : ℚ) / 1152921504606846976⟩, ⟨(203740777851 : ℚ) / 144115188075855872, (441848959483 : ℚ) / 288230376151711744⟩], ![⟨(-128645926174133 : ℚ) / 1152921504606846976, (-27716499557825 : ℚ) / 288230376151711744⟩, ⟨(-215655757626255 : ℚ) / 576460752303423488, (-404207058471545 : ℚ) / 1152921504606846976⟩, ⟨(-398328515883445 : ℚ) / 1152921504606846976, (-370821271322117 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg3Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
