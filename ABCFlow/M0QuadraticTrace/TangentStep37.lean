/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState38
import ABCFlow.M0QuadraticData.TangentState37
import ABCFlow.M0QuadraticTrace.Step37

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step37 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(-1517090050805 : ℚ) / 72057594037927936, (-10434675097979 : ℚ) / 576460752303423488⟩, ⟨(2558939785147 : ℚ) / 288230376151711744, (6240270723511 : ℚ) / 576460752303423488⟩, ⟨(-17062233012255 : ℚ) / 1152921504606846976, (-14749961089031 : ℚ) / 1152921504606846976⟩], ![⟨(117567807599745 : ℚ) / 1152921504606846976, (68205282559171 : ℚ) / 576460752303423488⟩, ⟨(636518175401881 : ℚ) / 1152921504606846976, (83346844331685 : ℚ) / 144115188075855872⟩, ⟨(98687797055329 : ℚ) / 144115188075855872, (49542238286531 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts M0QuadraticTrace.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
