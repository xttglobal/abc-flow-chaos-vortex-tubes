/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState3
import ABCFlow.Leg3Trace.Q1TangentStep1
import ABCFlow.Leg3Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-338186809949 : ℚ) / 576460752303423488, (-161702581535 : ℚ) / 288230376151711744⟩, ⟨(-1726102820089 : ℚ) / 1152921504606846976, (-822739920301 : ℚ) / 576460752303423488⟩, ⟨(48541955015 : ℚ) / 144115188075855872, (146309987399 : ℚ) / 288230376151711744⟩], ![⟨(-94730859520873 : ℚ) / 288230376151711744, (-94222161629243 : ℚ) / 288230376151711744⟩, ⟨(18801211845055 : ℚ) / 576460752303423488, (86186388685591 : ℚ) / 1152921504606846976⟩, ⟨(-39234530062325 : ℚ) / 1152921504606846976, (-25209729922071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg3Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
