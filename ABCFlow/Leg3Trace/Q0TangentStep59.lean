/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState60
import ABCFlow.Leg3Data.Q0TangentState59
import ABCFlow.Leg3Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(132557902791323 : ℚ) / 288230376151711744, (289805933104313 : ℚ) / 576460752303423488⟩, ⟨(-262346934441519 : ℚ) / 576460752303423488, (-29601815131649 : ℚ) / 72057594037927936⟩, ⟨(409750491512743 : ℚ) / 1152921504606846976, (112252929424703 : ℚ) / 288230376151711744⟩], ![⟨(3278853933160413 : ℚ) / 1152921504606846976, (1797901004225099 : ℚ) / 576460752303423488⟩, ⟨(-1840901405889259 : ℚ) / 576460752303423488, (-3358090898410059 : ℚ) / 1152921504606846976⟩, ⟨(2586662573076063 : ℚ) / 1152921504606846976, (722483065253455 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg3Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
