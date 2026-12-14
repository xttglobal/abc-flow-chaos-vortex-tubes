/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState177
import ABCFlow.Leg6Data.Q3TangentState176
import ABCFlow.Leg6Trace.Q3Step176

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step176 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step176
  inputBox := box176
  outputBox := box177
  tubeBox := ![![⟨(-1348048662683 : ℚ) / 9007199254740992, (-34547180699513 : ℚ) / 288230376151711744⟩, ⟨(164048902461091 : ℚ) / 1152921504606846976, (227431900062401 : ℚ) / 1152921504606846976⟩, ⟨(195925945710395 : ℚ) / 576460752303423488, (210329553591563 : ℚ) / 576460752303423488⟩], ![⟨(274749142692907 : ℚ) / 576460752303423488, (664162956527143 : ℚ) / 1152921504606846976⟩, ⟨(-567010688133227 : ℚ) / 1152921504606846976, (-358079843002289 : ℚ) / 1152921504606846976⟩, ⟨(-68984688177783 : ℚ) / 72057594037927936, (-1019667389183865 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step176_accepted : step176.check = true := by
  apply step176.check_of_parts ABCFlow.Leg6Trace.Q3.step176_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
