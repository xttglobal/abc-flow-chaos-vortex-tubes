/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState104
import ABCFlow.Leg2Data.Q1TangentState103
import ABCFlow.Leg2Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-69423500101533 : ℚ) / 576460752303423488, (-13808375966235 : ℚ) / 144115188075855872⟩, ⟨(-11497893751661 : ℚ) / 18014398509481984, (-643244907056873 : ℚ) / 1152921504606846976⟩, ⟨(-795467326890003 : ℚ) / 1152921504606846976, (-700430464088791 : ℚ) / 1152921504606846976⟩], ![⟨(-26735004996875 : ℚ) / 72057594037927936, (-2417013936847 : ℚ) / 9007199254740992⟩, ⟨(-2856285932802435 : ℚ) / 1152921504606846976, (-1243174148301545 : ℚ) / 576460752303423488⟩, ⟨(-2988579908597515 : ℚ) / 1152921504606846976, (-2615556468813251 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg2Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
