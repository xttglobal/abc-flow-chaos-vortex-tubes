/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState100
import ABCFlow.N0ReturnData.Q0TangentState99
import ABCFlow.N0ReturnTrace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-242966988095099 : ℚ) / 1152921504606846976, (-223851405655935 : ℚ) / 1152921504606846976⟩, ⟨(-1134269584170271 : ℚ) / 1152921504606846976, (-525940609703863 : ℚ) / 576460752303423488⟩, ⟨(-298903575319387 : ℚ) / 288230376151711744, (-1117131583781417 : ℚ) / 1152921504606846976⟩], ![⟨(-397472421514177 : ℚ) / 576460752303423488, (-354430787353309 : ℚ) / 576460752303423488⟩, ⟨(-4071983095822775 : ℚ) / 1152921504606846976, (-1878896917329881 : ℚ) / 576460752303423488⟩, ⟨(-4169600571825743 : ℚ) / 1152921504606846976, (-968393627280971 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.N0ReturnTrace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
