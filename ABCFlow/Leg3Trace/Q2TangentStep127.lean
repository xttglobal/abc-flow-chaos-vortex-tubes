/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState128
import ABCFlow.Leg3Data.Q2TangentState127
import ABCFlow.Leg3Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(265794223000371 : ℚ) / 576460752303423488, (544053088474083 : ℚ) / 1152921504606846976⟩, ⟨(6435906485079 : ℚ) / 18014398509481984, (211378867732839 : ℚ) / 576460752303423488⟩, ⟨(-152697371996247 : ℚ) / 288230376151711744, (-298798165586003 : ℚ) / 576460752303423488⟩], ![⟨(1308946004592451 : ℚ) / 576460752303423488, (1354848482305497 : ℚ) / 576460752303423488⟩, ⟨(2127367057334957 : ℚ) / 1152921504606846976, (2205664928971945 : ℚ) / 1152921504606846976⟩, ⟨(-764280421100957 : ℚ) / 288230376151711744, (-2958195966942637 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg3Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
