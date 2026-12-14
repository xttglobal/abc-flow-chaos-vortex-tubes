/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState52
import ABCFlow.Leg4Data.Q3TangentState51
import ABCFlow.Leg4Trace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(174737989733549 : ℚ) / 1152921504606846976, (204834318568457 : ℚ) / 1152921504606846976⟩, ⟨(-160097894334113 : ℚ) / 1152921504606846976, (-8361711511011 : ℚ) / 72057594037927936⟩, ⟨(64623764164173 : ℚ) / 576460752303423488, (153078160779647 : ℚ) / 1152921504606846976⟩], ![⟨(231535131645419 : ℚ) / 288230376151711744, (547093561254023 : ℚ) / 576460752303423488⟩, ⟨(-82328583060931 : ℚ) / 72057594037927936, (-1186286740144003 : ℚ) / 1152921504606846976⟩, ⟨(355649630818909 : ℚ) / 1152921504606846976, (524684422012633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg4Trace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
