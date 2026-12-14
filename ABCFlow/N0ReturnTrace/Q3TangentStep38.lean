/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState39
import ABCFlow.N0ReturnData.Q3TangentState38
import ABCFlow.N0ReturnTrace.Q3Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(28051190458747 : ℚ) / 1152921504606846976, (32607722655759 : ℚ) / 1152921504606846976⟩, ⟨(-17655885902807 : ℚ) / 1152921504606846976, (-7257260595921 : ℚ) / 576460752303423488⟩, ⟨(19389390798313 : ℚ) / 1152921504606846976, (22395968440415 : ℚ) / 1152921504606846976⟩], ![⟨(126377587915495 : ℚ) / 1152921504606846976, (152055048964271 : ℚ) / 1152921504606846976⟩, ⟨(-403400671318229 : ℚ) / 576460752303423488, (-50209539154715 : ℚ) / 72057594037927936⟩, ⟨(-303595045884335 : ℚ) / 576460752303423488, (-286961798963803 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.N0ReturnTrace.Q3.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
