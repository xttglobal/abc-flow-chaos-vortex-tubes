/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState71
import ABCFlow.Leg6Data.Q2TangentState70
import ABCFlow.Leg6Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(-25101483943867 : ℚ) / 288230376151711744, (-88918543706479 : ℚ) / 1152921504606846976⟩, ⟨(-126038971977255 : ℚ) / 1152921504606846976, (-114546264920669 : ℚ) / 1152921504606846976⟩, ⟨(60919044276761 : ℚ) / 1152921504606846976, (37440594719051 : ℚ) / 576460752303423488⟩], ![⟨(-54876178539669 : ℚ) / 72057594037927936, (-192554666921253 : ℚ) / 288230376151711744⟩, ⟨(-665029686472863 : ℚ) / 576460752303423488, (-614062914925513 : ℚ) / 576460752303423488⟩, ⟨(523383953652927 : ℚ) / 1152921504606846976, (675107519931863 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg6Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
