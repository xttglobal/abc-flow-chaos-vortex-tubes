/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState51
import ABCFlow.Leg6Data.Q2TangentState50
import ABCFlow.Leg6Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(-4213172115991 : ℚ) / 1152921504606846976, (-151676047891 : ℚ) / 288230376151711744⟩, ⟨(-16891055097869 : ℚ) / 576460752303423488, (-30596384667171 : ℚ) / 1152921504606846976⟩, ⟨(23039796142943 : ℚ) / 1152921504606846976, (26131401405499 : ℚ) / 1152921504606846976⟩], ![⟨(31838550572861 : ℚ) / 576460752303423488, (5996759025703 : ℚ) / 72057594037927936⟩, ⟨(-102867761372933 : ℚ) / 576460752303423488, (-76549977040799 : ℚ) / 576460752303423488⟩, ⟨(491231382721235 : ℚ) / 1152921504606846976, (250436285129133 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg6Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
