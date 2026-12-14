/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState105
import ABCFlow.Leg2Data.Q1TangentState104
import ABCFlow.Leg2Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-112733835557259 : ℚ) / 1152921504606846976, (-5282938476579 : ℚ) / 72057594037927936⟩, ⟨(-163445075952683 : ℚ) / 288230376151711744, (-566424803080419 : ℚ) / 1152921504606846976⟩, ⟨(-710934916050807 : ℚ) / 1152921504606846976, (-620319049375889 : ℚ) / 1152921504606846976⟩], ![⟨(-323848226325817 : ℚ) / 1152921504606846976, (-207992283183703 : ℚ) / 1152921504606846976⟩, ⟨(-1270633433312121 : ℚ) / 576460752303423488, (-2192266037030053 : ℚ) / 1152921504606846976⟩, ⟨(-2672229860357883 : ℚ) / 1152921504606846976, (-579496161626529 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg2Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
