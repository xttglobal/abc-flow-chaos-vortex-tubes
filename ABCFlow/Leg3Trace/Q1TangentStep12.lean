/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState13
import ABCFlow.Leg3Data.Q1TangentState12
import ABCFlow.Leg3Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(255072955783 : ℚ) / 576460752303423488, (688924408447 : ℚ) / 1152921504606846976⟩, ⟨(-925858572333 : ℚ) / 1152921504606846976, (-781077531345 : ℚ) / 1152921504606846976⟩, ⟨(634879397523 : ℚ) / 576460752303423488, (1334124881905 : ℚ) / 1152921504606846976⟩], ![⟨(-210903250042973 : ℚ) / 1152921504606846976, (-185841143236021 : ℚ) / 1152921504606846976⟩, ⟨(-162311143673487 : ℚ) / 576460752303423488, (-297046577117081 : ℚ) / 1152921504606846976⟩, ⟨(-36023399063461 : ℚ) / 144115188075855872, (-259634268769391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg3Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
