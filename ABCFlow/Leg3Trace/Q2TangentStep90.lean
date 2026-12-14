/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState91
import ABCFlow.Leg3Data.Q2TangentState90
import ABCFlow.Leg3Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-19007539113555 : ℚ) / 288230376151711744, (-22929670219399 : ℚ) / 576460752303423488⟩, ⟨(-701950570885369 : ℚ) / 1152921504606846976, (-619792988841853 : ℚ) / 1152921504606846976⟩, ⟨(-735454294663821 : ℚ) / 1152921504606846976, (-657233905842497 : ℚ) / 1152921504606846976⟩], ![⟨(-179812474884139 : ℚ) / 576460752303423488, (-123153286749987 : ℚ) / 576460752303423488⟩, ⟨(-2903526028863531 : ℚ) / 1152921504606846976, (-2562831329772877 : ℚ) / 1152921504606846976⟩, ⟨(-1429954559545027 : ℚ) / 576460752303423488, (-630923953833465 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg3Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
