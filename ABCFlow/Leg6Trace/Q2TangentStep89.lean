/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState90
import ABCFlow.Leg6Data.Q2TangentState89
import ABCFlow.Leg6Trace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-248850347349 : ℚ) / 18014398509481984, (-7555278061719 : ℚ) / 576460752303423488⟩, ⟨(-30335520119195 : ℚ) / 576460752303423488, (-7548817807139 : ℚ) / 144115188075855872⟩, ⟨(-67992869803021 : ℚ) / 1152921504606846976, (-16206971101113 : ℚ) / 288230376151711744⟩], ![⟨(1074567389353 : ℚ) / 288230376151711744, (1022296357595 : ℚ) / 72057594037927936⟩, ⟨(-500772379161969 : ℚ) / 576460752303423488, (-244662893522417 : ℚ) / 288230376151711744⟩, ⟨(-453030772916195 : ℚ) / 576460752303423488, (-437223207353057 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg6Trace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
