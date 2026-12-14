/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState64
import ABCFlow.Leg4Data.Q3TangentState63
import ABCFlow.Leg4Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(678319841165273 : ℚ) / 1152921504606846976, (693119812354487 : ℚ) / 1152921504606846976⟩, ⟨(-327535634830567 : ℚ) / 576460752303423488, (-316805826314627 : ℚ) / 576460752303423488⟩, ⟨(16504379504069 : ℚ) / 36028797018963968, (135238279088487 : ℚ) / 288230376151711744⟩], ![⟨(3681844637016123 : ℚ) / 1152921504606846976, (3765571124417219 : ℚ) / 1152921504606846976⟩, ⟨(-3941009170711267 : ℚ) / 1152921504606846976, (-1913269400802169 : ℚ) / 576460752303423488⟩, ⟨(3074166712944075 : ℚ) / 1152921504606846976, (1586604507451455 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg4Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
