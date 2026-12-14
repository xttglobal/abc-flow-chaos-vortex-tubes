/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState184
import ABCFlow.Leg6Data.Q1TangentState183
import ABCFlow.Leg6Trace.Q1Step183

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step183 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step183
  inputBox := box183
  outputBox := box184
  tubeBox := ![![⟨(-253145892310989 : ℚ) / 576460752303423488, (-204173512546971 : ℚ) / 576460752303423488⟩, ⟨(-283142062700259 : ℚ) / 1152921504606846976, (-90804306546901 : ℚ) / 576460752303423488⟩, ⟨(528593392394551 : ℚ) / 1152921504606846976, (38965893363639 : ℚ) / 72057594037927936⟩], ![⟨(1314218118156203 : ℚ) / 1152921504606846976, (840327929232301 : ℚ) / 576460752303423488⟩, ⟨(84297375594683 : ℚ) / 144115188075855872, (1040265317038663 : ℚ) / 1152921504606846976⟩, ⟨(-243601181679249 : ℚ) / 144115188075855872, (-1558867984201207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step183_accepted : step183.check = true := by
  apply step183.check_of_parts ABCFlow.Leg6Trace.Q1.step183_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
