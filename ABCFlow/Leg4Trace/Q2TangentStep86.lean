/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState87
import ABCFlow.Leg4Data.Q2TangentState86
import ABCFlow.Leg4Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(30428524355495 : ℚ) / 576460752303423488, (77421461015287 : ℚ) / 1152921504606846976⟩, ⟨(-389138132540863 : ℚ) / 1152921504606846976, (-343877970773957 : ℚ) / 1152921504606846976⟩, ⟨(-439813291665559 : ℚ) / 1152921504606846976, (-391459108996889 : ℚ) / 1152921504606846976⟩], ![⟨(144598690687677 : ℚ) / 1152921504606846976, (104270327713671 : ℚ) / 576460752303423488⟩, ⟨(-360111195318591 : ℚ) / 288230376151711744, (-642861085067423 : ℚ) / 576460752303423488⟩, ⟨(-1386195591512419 : ℚ) / 1152921504606846976, (-1201472668623149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg4Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
