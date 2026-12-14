/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState100
import ABCFlow.Leg4Data.Q1TangentState99
import ABCFlow.Leg4Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-248485452809395 : ℚ) / 1152921504606846976, (-118931081934691 : ℚ) / 576460752303423488⟩, ⟨(-1231307713867231 : ℚ) / 1152921504606846976, (-75073899818075 : ℚ) / 72057594037927936⟩, ⟨(-1277890551217779 : ℚ) / 1152921504606846976, (-627451670283273 : ℚ) / 576460752303423488⟩], ![⟨(-803079696003949 : ℚ) / 1152921504606846976, (-773942101172669 : ℚ) / 1152921504606846976⟩, ⟨(-2129173977176517 : ℚ) / 576460752303423488, (-4124818984683639 : ℚ) / 1152921504606846976⟩, ⟨(-1076538011777391 : ℚ) / 288230376151711744, (-2099708247539879 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg4Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
