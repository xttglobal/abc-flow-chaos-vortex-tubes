/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState68
import ABCFlow.Leg8Data.Q3TangentState67
import ABCFlow.Leg8Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(61452764005569 : ℚ) / 144115188075855872, (276764859738801 : ℚ) / 576460752303423488⟩, ⟨(-533031785578481 : ℚ) / 1152921504606846976, (-474839364991619 : ℚ) / 1152921504606846976⟩, ⟨(291103445242873 : ℚ) / 1152921504606846976, (179299620059437 : ℚ) / 576460752303423488⟩], ![⟨(601335746155363 : ℚ) / 288230376151711744, (1379164900858603 : ℚ) / 576460752303423488⟩, ⟨(-3022143284208939 : ℚ) / 1152921504606846976, (-2673525997202181 : ℚ) / 1152921504606846976⟩, ⟨(1862599961534555 : ℚ) / 1152921504606846976, (2201895426979079 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg8Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
