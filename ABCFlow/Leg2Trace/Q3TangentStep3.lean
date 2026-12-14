/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState4
import ABCFlow.Leg2Data.Q3TangentState3
import ABCFlow.Leg2Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-347276653299 : ℚ) / 576460752303423488, (-80692646741 : ℚ) / 144115188075855872⟩, ⟨(-1891178576835 : ℚ) / 1152921504606846976, (-456284312853 : ℚ) / 288230376151711744⟩, ⟨(607259997935 : ℚ) / 1152921504606846976, (200980688197 : ℚ) / 288230376151711744⟩], ![⟨(-47206333432827 : ℚ) / 144115188075855872, (-373537381298449 : ℚ) / 1152921504606846976⟩, ⟨(-10605455452229 : ℚ) / 1152921504606846976, (19022908653703 : ℚ) / 576460752303423488⟩, ⟨(-13817490720475 : ℚ) / 288230376151711744, (-19598716972153 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg2Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
