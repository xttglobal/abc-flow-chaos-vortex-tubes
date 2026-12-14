/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState23
import ABCFlow.Leg4Data.Q0TangentState22
import ABCFlow.Leg4Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(2621940009255 : ℚ) / 1152921504606846976, (2970391979815 : ℚ) / 1152921504606846976⟩, ⟨(-46957766945 : ℚ) / 144115188075855872, (-19604949229 : ℚ) / 72057594037927936⟩, ⟨(2612566805055 : ℚ) / 1152921504606846976, (1438232668501 : ℚ) / 576460752303423488⟩], ![⟨(-13877946078059 : ℚ) / 288230376151711744, (-5762473674021 : ℚ) / 144115188075855872⟩, ⟨(-594796875945589 : ℚ) / 1152921504606846976, (-70929637050479 : ℚ) / 144115188075855872⟩, ⟨(-279867860065317 : ℚ) / 576460752303423488, (-133343316345503 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg4Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
