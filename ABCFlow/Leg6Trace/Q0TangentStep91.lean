/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState92
import ABCFlow.Leg6Data.Q0TangentState91
import ABCFlow.Leg6Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-18581587967235 : ℚ) / 1152921504606846976, (-8517758509375 : ℚ) / 576460752303423488⟩, ⟨(-7521798604237 : ℚ) / 144115188075855872, (-29712981646703 : ℚ) / 576460752303423488⟩, ⟨(-73102748246321 : ℚ) / 1152921504606846976, (-35188542534271 : ℚ) / 576460752303423488⟩], ![⟨(27038904280831 : ℚ) / 1152921504606846976, (1220295358925 : ℚ) / 36028797018963968⟩, ⟨(-517147464404861 : ℚ) / 576460752303423488, (-253626443006959 : ℚ) / 288230376151711744⟩, ⟨(-939198791215061 : ℚ) / 1152921504606846976, (-917969837424491 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg6Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
