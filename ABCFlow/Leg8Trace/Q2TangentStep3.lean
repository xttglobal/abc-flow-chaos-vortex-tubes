/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState4
import ABCFlow.Leg8Data.Q2TangentState3
import ABCFlow.Leg8Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-397868456451 : ℚ) / 576460752303423488, (-369828370613 : ℚ) / 576460752303423488⟩, ⟨(-2162065721595 : ℚ) / 1152921504606846976, (-260793077823 : ℚ) / 144115188075855872⟩, ⟨(693543492275 : ℚ) / 1152921504606846976, (918151841797 : ℚ) / 1152921504606846976⟩], ![⟨(-94361988850643 : ℚ) / 288230376151711744, (-373310599415509 : ℚ) / 1152921504606846976⟩, ⟨(-10243936411761 : ℚ) / 1152921504606846976, (38383831206905 : ℚ) / 1152921504606846976⟩, ⟨(-55765350425425 : ℚ) / 1152921504606846976, (-39579537547873 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg8Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
