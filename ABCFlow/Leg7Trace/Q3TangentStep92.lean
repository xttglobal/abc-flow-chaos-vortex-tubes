/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState93
import ABCFlow.Leg7Data.Q3TangentState92
import ABCFlow.Leg7Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-140636406485939 : ℚ) / 1152921504606846976, (-12439515521457 : ℚ) / 144115188075855872⟩, ⟨(-1020978755851623 : ℚ) / 1152921504606846976, (-113606231451685 : ℚ) / 144115188075855872⟩, ⟨(-1059666120736199 : ℚ) / 1152921504606846976, (-475786851594771 : ℚ) / 576460752303423488⟩], ![⟨(-34217572506713 : ℚ) / 72057594037927936, (-12901724438843 : ℚ) / 36028797018963968⟩, ⟨(-3691999746436595 : ℚ) / 1152921504606846976, (-3278252790071915 : ℚ) / 1152921504606846976⟩, ⟨(-1817783141233149 : ℚ) / 576460752303423488, (-3224647855678909 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg7Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
