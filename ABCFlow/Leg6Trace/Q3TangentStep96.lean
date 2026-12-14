/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState97
import ABCFlow.Leg6Data.Q3TangentState96
import ABCFlow.Leg6Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-33044818748677 : ℚ) / 1152921504606846976, (-28909837238537 : ℚ) / 1152921504606846976⟩, ⟨(-52345100276687 : ℚ) / 1152921504606846976, (-48808973378715 : ℚ) / 1152921504606846976⟩, ⟨(-84027516426831 : ℚ) / 1152921504606846976, (-81784566497447 : ℚ) / 1152921504606846976⟩], ![⟨(94804442679461 : ℚ) / 1152921504606846976, (14311719252625 : ℚ) / 144115188075855872⟩, ⟨(-1080114060695133 : ℚ) / 1152921504606846976, (-66988971936153 : ℚ) / 72057594037927936⟩, ⟨(-116777986875845 : ℚ) / 144115188075855872, (-914343452848071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg6Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
