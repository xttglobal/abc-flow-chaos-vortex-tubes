/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState53
import ABCFlow.Leg2Data.Q3TangentState52
import ABCFlow.Leg2Trace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(231089508835387 : ℚ) / 1152921504606846976, (134718525302961 : ℚ) / 576460752303423488⟩, ⟨(-216135559906319 : ℚ) / 1152921504606846976, (-181636104719417 : ℚ) / 1152921504606846976⟩, ⟨(171144183239225 : ℚ) / 1152921504606846976, (201351558622539 : ℚ) / 1152921504606846976⟩], ![⟨(1342015473317781 : ℚ) / 1152921504606846976, (787275343235079 : ℚ) / 576460752303423488⟩, ⟨(-432554257019413 : ℚ) / 288230376151711744, (-766699403717367 : ℚ) / 576460752303423488⟩, ⟨(360397745232141 : ℚ) / 576460752303423488, (472215774014197 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg2Trace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
