/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState69
import ABCFlow.Leg7Data.Q2TangentState68
import ABCFlow.Leg7Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(520834301883865 : ℚ) / 1152921504606846976, (586544903159675 : ℚ) / 1152921504606846976⟩, ⟨(-565360856660531 : ℚ) / 1152921504606846976, (-503568920375071 : ℚ) / 1152921504606846976⟩, ⟨(154477727885193 : ℚ) / 576460752303423488, (23784922972093 : ℚ) / 72057594037927936⟩], ![⟨(1319323181782779 : ℚ) / 576460752303423488, (756862076226641 : ℚ) / 288230376151711744⟩, ⟨(-3317109504522259 : ℚ) / 1152921504606846976, (-733321433558865 : ℚ) / 288230376151711744⟩, ⟨(255153580487837 : ℚ) / 144115188075855872, (2414716425178997 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg7Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
