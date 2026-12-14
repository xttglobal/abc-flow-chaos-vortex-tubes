/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState117
import ABCFlow.Leg7Data.Q3TangentState116
import ABCFlow.Leg7Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111277139867923 : ℚ) / 1152921504606846976, (34089121117375 : ℚ) / 288230376151711744⟩, ⟨(-152201751658425 : ℚ) / 1152921504606846976, (-26949254561507 : ℚ) / 288230376151711744⟩, ⟨(-159014618368383 : ℚ) / 576460752303423488, (-151689381235295 : ℚ) / 576460752303423488⟩], ![⟨(527423337687223 : ℚ) / 1152921504606846976, (318166207112423 : ℚ) / 576460752303423488⟩, ⟨(-503861330402713 : ℚ) / 1152921504606846976, (-314995298158493 : ℚ) / 1152921504606846976⟩, ⟨(-300504514582295 : ℚ) / 288230376151711744, (-1153553935339223 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg7Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
