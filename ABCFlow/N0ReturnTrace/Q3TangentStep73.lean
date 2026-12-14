/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState74
import ABCFlow.N0ReturnData.Q3TangentState73
import ABCFlow.N0ReturnTrace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(56397544662869 : ℚ) / 288230376151711744, (256174933843445 : ℚ) / 1152921504606846976⟩, ⟨(-257894190930277 : ℚ) / 1152921504606846976, (-7249018601719 : ℚ) / 36028797018963968⟩, ⟨(-29278970703717 : ℚ) / 1152921504606846976, (14628332453775 : ℚ) / 1152921504606846976⟩], ![⟨(496254625452215 : ℚ) / 576460752303423488, (1179921295214567 : ℚ) / 1152921504606846976⟩, ⟨(-725828098560969 : ℚ) / 576460752303423488, (-317581677435285 : ℚ) / 288230376151711744⟩, ⟨(295117757125017 : ℚ) / 1152921504606846976, (518018764915557 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.N0ReturnTrace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
