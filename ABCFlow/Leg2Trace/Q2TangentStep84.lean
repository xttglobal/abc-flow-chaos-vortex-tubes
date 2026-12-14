/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState85
import ABCFlow.Leg2Data.Q2TangentState84
import ABCFlow.Leg2Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(31463413244119 : ℚ) / 576460752303423488, (79080948473927 : ℚ) / 1152921504606846976⟩, ⟨(-11011438094797 : ℚ) / 36028797018963968, (-156136793756235 : ℚ) / 576460752303423488⟩, ⟨(-399302633283795 : ℚ) / 1152921504606846976, (-44410456514839 : ℚ) / 144115188075855872⟩], ![⟨(165984506393645 : ℚ) / 1152921504606846976, (117628947937551 : ℚ) / 576460752303423488⟩, ⟨(-183373972824909 : ℚ) / 144115188075855872, (-1317465053528303 : ℚ) / 1152921504606846976⟩, ⟨(-1384200574775929 : ℚ) / 1152921504606846976, (-1198188232202981 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg2Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
