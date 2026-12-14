/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState110
import ABCFlow.Leg2Data.Q2TangentState109
import ABCFlow.Leg2Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-482088390501 : ℚ) / 288230376151711744, (17792392723773 : ℚ) / 1152921504606846976⟩, ⟨(-21409338934891 : ℚ) / 72057594037927936, (-145444200023607 : ℚ) / 576460752303423488⟩, ⟨(-198886988291415 : ℚ) / 576460752303423488, (-87194351768335 : ℚ) / 288230376151711744⟩], ![⟨(105048955100037 : ℚ) / 1152921504606846976, (182697000110023 : ℚ) / 1152921504606846976⟩, ⟨(-334283264064697 : ℚ) / 288230376151711744, (-1123990294405449 : ℚ) / 1152921504606846976⟩, ⟨(-95088214627905 : ℚ) / 72057594037927936, (-83305780263961 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg2Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
