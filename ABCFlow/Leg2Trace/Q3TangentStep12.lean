/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState13
import ABCFlow.Leg2Data.Q3TangentState12
import ABCFlow.Leg2Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(548151087763 : ℚ) / 1152921504606846976, (185034503777 : ℚ) / 288230376151711744⟩, ⟨(-497219442703 : ℚ) / 576460752303423488, (-209725514469 : ℚ) / 288230376151711744⟩, ⟨(341018044553 : ℚ) / 288230376151711744, (1433200784655 : ℚ) / 1152921504606846976⟩], ![⟨(-105407153212557 : ℚ) / 576460752303423488, (-23217065527735 : ℚ) / 144115188075855872⟩, ⟨(-324689207111509 : ℚ) / 1152921504606846976, (-297115974522773 : ℚ) / 1152921504606846976⟩, ⟨(-36023049535481 : ℚ) / 144115188075855872, (-259633961266271 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg2Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
