/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState102
import ABCFlow.Leg3Data.Q3TangentState101
import ABCFlow.Leg3Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-91898580837811 : ℚ) / 576460752303423488, (-79390395795883 : ℚ) / 576460752303423488⟩, ⟨(-439679870886127 : ℚ) / 576460752303423488, (-197440809414163 : ℚ) / 288230376151711744⟩, ⟨(-469128201734749 : ℚ) / 576460752303423488, (-212082470347475 : ℚ) / 288230376151711744⟩], ![⟨(-328979781562077 : ℚ) / 576460752303423488, (-542924475780703 : ℚ) / 1152921504606846976⟩, ⟨(-1804448639484961 : ℚ) / 576460752303423488, (-1613199540567219 : ℚ) / 576460752303423488⟩, ⟨(-3738668185327079 : ℚ) / 1152921504606846976, (-839953489698053 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg3Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
