/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState23
import ABCFlow.Leg6Data.Q2TangentState22
import ABCFlow.Leg6Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(-15508126463639 : ℚ) / 1152921504606846976, (-7052241366063 : ℚ) / 576460752303423488⟩, ⟨(-7657038798697 : ℚ) / 288230376151711744, (-28644453914519 : ℚ) / 1152921504606846976⟩, ⟨(-2161292249717 : ℚ) / 288230376151711744, (-3393591469705 : ℚ) / 576460752303423488⟩], ![⟨(-249975230464093 : ℚ) / 1152921504606846976, (-228399035475905 : ℚ) / 1152921504606846976⟩, ⟨(544235189927909 : ℚ) / 1152921504606846976, (77839023773513 : ℚ) / 144115188075855872⟩, ⟨(715107639129743 : ℚ) / 1152921504606846976, (100899902319815 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg6Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
