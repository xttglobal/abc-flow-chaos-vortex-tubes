/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState12
import ABCFlow.Leg3Data.Q3TangentState11
import ABCFlow.Leg3Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(10391532581 : ℚ) / 36028797018963968, (31902699239 : ℚ) / 72057594037927936⟩, ⟨(-266815926347 : ℚ) / 288230376151711744, (-458521139871 : ℚ) / 576460752303423488⟩, ⟨(1219187125941 : ℚ) / 1152921504606846976, (1269759181731 : ℚ) / 1152921504606846976⟩], ![⟨(-14717914072103 : ℚ) / 72057594037927936, (-209394390336673 : ℚ) / 1152921504606846976⟩, ⟨(-298049238546643 : ℚ) / 1152921504606846976, (-269198170134401 : ℚ) / 1152921504606846976⟩, ⟨(-130051464288551 : ℚ) / 576460752303423488, (-115651342549883 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg3Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
