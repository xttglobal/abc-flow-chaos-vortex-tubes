/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState79
import ABCFlow.Leg2Data.Q3TangentState78
import ABCFlow.Leg2Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(136889812687981 : ℚ) / 1152921504606846976, (150210585262813 : ℚ) / 1152921504606846976⟩, ⟨(-204942612720787 : ℚ) / 1152921504606846976, (-24749448375439 : ℚ) / 144115188075855872⟩, ⟨(-92086357507265 : ℚ) / 576460752303423488, (-38325006389537 : ℚ) / 288230376151711744⟩], ![⟨(261948895137987 : ℚ) / 576460752303423488, (76226317206859 : ℚ) / 144115188075855872⟩, ⟨(-1031428285685411 : ℚ) / 1152921504606846976, (-31076570141787 : ℚ) / 36028797018963968⟩, ⟨(-478498135299851 : ℚ) / 1152921504606846976, (-328653518543627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg2Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
