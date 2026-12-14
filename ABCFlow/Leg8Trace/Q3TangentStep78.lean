/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState79
import ABCFlow.Leg8Data.Q3TangentState78
import ABCFlow.Leg8Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(79507205645395 : ℚ) / 576460752303423488, (174623519634089 : ℚ) / 1152921504606846976⟩, ⟨(-29453426946271 : ℚ) / 144115188075855872, (-114019974126295 : ℚ) / 576460752303423488⟩, ⟨(-209261545365277 : ℚ) / 1152921504606846976, (-173537354690687 : ℚ) / 1152921504606846976⟩], ![⟨(535771324453677 : ℚ) / 1152921504606846976, (624181020545815 : ℚ) / 1152921504606846976⟩, ⟨(-523035844212443 : ℚ) / 576460752303423488, (-251538750180797 : ℚ) / 288230376151711744⟩, ⟨(-472207885081069 : ℚ) / 1152921504606846976, (-319716918070759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg8Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
