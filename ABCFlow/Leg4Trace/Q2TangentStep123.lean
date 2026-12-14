/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState124
import ABCFlow.Leg4Data.Q2TangentState123
import ABCFlow.Leg4Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(144224996101233 : ℚ) / 576460752303423488, (343542591370471 : ℚ) / 1152921504606846976⟩, ⟨(33663539598253 : ℚ) / 288230376151711744, (196989786166387 : ℚ) / 1152921504606846976⟩, ⟨(-219341739306671 : ℚ) / 576460752303423488, (-96626562353403 : ℚ) / 288230376151711744⟩], ![⟨(1181310070721277 : ℚ) / 1152921504606846976, (1426808011181323 : ℚ) / 1152921504606846976⟩, ⟨(636557059062019 : ℚ) / 1152921504606846976, (226351600727427 : ℚ) / 288230376151711744⟩, ⟨(-1783447497579945 : ℚ) / 1152921504606846976, (-382527280822903 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg4Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
