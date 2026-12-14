/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState112
import ABCFlow.Leg3Data.Q1TangentState111
import ABCFlow.Leg3Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(14125595452873 : ℚ) / 576460752303423488, (44660222245013 : ℚ) / 1152921504606846976⟩, ⟨(-249759270256193 : ℚ) / 1152921504606846976, (-104472572530841 : ℚ) / 576460752303423488⟩, ⟨(-157216904170619 : ℚ) / 576460752303423488, (-140600934462729 : ℚ) / 576460752303423488⟩], ![⟨(224510549775587 : ℚ) / 1152921504606846976, (36678770282167 : ℚ) / 144115188075855872⟩, ⟨(-506070279761203 : ℚ) / 576460752303423488, (-103962811830555 : ℚ) / 144115188075855872⟩, ⟨(-319570055185547 : ℚ) / 288230376151711744, (-1146254541147475 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg3Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
