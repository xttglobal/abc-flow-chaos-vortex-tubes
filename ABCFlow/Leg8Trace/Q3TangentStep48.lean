/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState49
import ABCFlow.Leg8Data.Q3TangentState48
import ABCFlow.Leg8Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(139873601397073 : ℚ) / 1152921504606846976, (41002972544961 : ℚ) / 288230376151711744⟩, ⟨(-60258030250805 : ℚ) / 576460752303423488, (-100369511225145 : ℚ) / 1152921504606846976⟩, ⟨(24888285695011 : ℚ) / 288230376151711744, (1841874063809 : ℚ) / 18014398509481984⟩], ![⟨(173969362929599 : ℚ) / 288230376151711744, (411581009749209 : ℚ) / 576460752303423488⟩, ⟨(-1136992661491563 : ℚ) / 1152921504606846976, (-262518398705677 : ℚ) / 288230376151711744⟩, ⟨(30974173747251 : ℚ) / 576460752303423488, (6063715554055 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg8Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
