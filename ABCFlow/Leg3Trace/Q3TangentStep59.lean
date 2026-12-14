/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState60
import ABCFlow.Leg3Data.Q3TangentState59
import ABCFlow.Leg3Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(132644391906603 : ℚ) / 288230376151711744, (290125631044039 : ℚ) / 576460752303423488⟩, ⟨(-525075559435751 : ℚ) / 1152921504606846976, (-473760767627999 : ℚ) / 1152921504606846976⟩, ⟨(410015085815381 : ℚ) / 1152921504606846976, (449522866397925 : ℚ) / 1152921504606846976⟩], ![⟨(413294321411713 : ℚ) / 144115188075855872, (3627577535985493 : ℚ) / 1152921504606846976⟩, ⟨(-1855147333959453 : ℚ) / 576460752303423488, (-3382520099264009 : ℚ) / 1152921504606846976⟩, ⟨(2606599578727413 : ℚ) / 1152921504606846976, (22761027383217 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg3Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
