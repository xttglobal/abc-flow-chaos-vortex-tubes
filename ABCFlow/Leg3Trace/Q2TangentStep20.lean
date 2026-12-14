/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState21
import ABCFlow.Leg3Data.Q2TangentState20
import ABCFlow.Leg3Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(542041725905 : ℚ) / 288230376151711744, (2459640331663 : ℚ) / 1152921504606846976⟩, ⟨(-148324858595 : ℚ) / 576460752303423488, (-279831565673 : ℚ) / 1152921504606846976⟩, ⟨(576308671231 : ℚ) / 288230376151711744, (2531153299175 : ℚ) / 1152921504606846976⟩], ![⟨(-73462683136203 : ℚ) / 1152921504606846976, (-30890384887367 : ℚ) / 576460752303423488⟩, ⟨(-541330900371075 : ℚ) / 1152921504606846976, (-256779677362775 : ℚ) / 576460752303423488⟩, ⟨(-506199229001093 : ℚ) / 1152921504606846976, (-59893669405655 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg3Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
