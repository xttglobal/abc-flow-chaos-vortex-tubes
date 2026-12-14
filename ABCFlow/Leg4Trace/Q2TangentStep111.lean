/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState112
import ABCFlow.Leg4Data.Q2TangentState111
import ABCFlow.Leg4Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(572185511275 : ℚ) / 144115188075855872, (25762759521617 : ℚ) / 1152921504606846976⟩, ⟨(-184484586862311 : ℚ) / 576460752303423488, (-312190406816313 : ℚ) / 1152921504606846976⟩, ⟨(-216810056641947 : ℚ) / 576460752303423488, (-381254977284953 : ℚ) / 1152921504606846976⟩], ![⟨(56223075825923 : ℚ) / 576460752303423488, (23485100820345 : ℚ) / 144115188075855872⟩, ⟨(-643882931472251 : ℚ) / 576460752303423488, (-537872228830339 : ℚ) / 576460752303423488⟩, ⟨(-186375602788253 : ℚ) / 144115188075855872, (-326667108807923 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg4Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
