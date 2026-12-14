/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState48
import ABCFlow.Leg3Data.Q0TangentState47
import ABCFlow.Leg3Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(98011254877445 : ℚ) / 1152921504606846976, (57466008297223 : ℚ) / 576460752303423488⟩, ⟨(-41345806848183 : ℚ) / 576460752303423488, (-34399433052853 : ℚ) / 576460752303423488⟩, ⟨(8658559755115 : ℚ) / 144115188075855872, (81998210874585 : ℚ) / 1152921504606846976⟩], ![⟨(288828433477055 : ℚ) / 576460752303423488, (341987246806879 : ℚ) / 576460752303423488⟩, ⟨(-516845991263211 : ℚ) / 576460752303423488, (-241655368910113 : ℚ) / 288230376151711744⟩, ⟨(-51091972334941 : ℚ) / 1152921504606846976, (62711937610795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg3Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
