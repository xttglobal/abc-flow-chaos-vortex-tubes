/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState61
import ABCFlow.Leg2Data.Q1TangentState60
import ABCFlow.Leg2Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(150494804825947 : ℚ) / 288230376151711744, (10071381674933 : ℚ) / 18014398509481984⟩, ⟨(-592155806877909 : ℚ) / 1152921504606846976, (-272872927404959 : ℚ) / 576460752303423488⟩, ⟨(57988315354369 : ℚ) / 144115188075855872, (248480404025867 : ℚ) / 576460752303423488⟩], ![⟨(3538726602229949 : ℚ) / 1152921504606846976, (474729079768773 : ℚ) / 144115188075855872⟩, ⟨(-978637343303105 : ℚ) / 288230376151711744, (-3636440999827853 : ℚ) / 1152921504606846976⟩, ⟨(88662366912971 : ℚ) / 36028797018963968, (3091242685331079 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg2Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
