/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState13
import ABCFlow.Leg6Data.Q0TangentState12
import ABCFlow.Leg6Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(-8365863495041 : ℚ) / 576460752303423488, (-8097587428307 : ℚ) / 576460752303423488⟩, ⟨(-7889670047881 : ℚ) / 576460752303423488, (-1829584046789 : ℚ) / 144115188075855872⟩, ⟨(978526435167 : ℚ) / 1152921504606846976, (1199465224885 : ℚ) / 1152921504606846976⟩], ![⟨(-74522872658603 : ℚ) / 1152921504606846976, (-15870414250161 : ℚ) / 288230376151711744⟩, ⟨(81902813248307 : ℚ) / 576460752303423488, (179878268410105 : ℚ) / 1152921504606846976⟩, ⟨(198561357636223 : ℚ) / 1152921504606846976, (56581059589615 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg6Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
