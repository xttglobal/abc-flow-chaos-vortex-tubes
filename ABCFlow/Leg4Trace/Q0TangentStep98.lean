/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState99
import ABCFlow.Leg4Data.Q0TangentState98
import ABCFlow.Leg4Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-15519187867513 : ℚ) / 72057594037927936, (-114365249880009 : ℚ) / 576460752303423488⟩, ⟨(-1246181276306975 : ℚ) / 1152921504606846976, (-1199337479381967 : ℚ) / 1152921504606846976⟩, ⟨(-646272202562155 : ℚ) / 576460752303423488, (-1239998210905359 : ℚ) / 1152921504606846976⟩], ![⟨(-405772967667771 : ℚ) / 576460752303423488, (-752697500048771 : ℚ) / 1152921504606846976⟩, ⟨(-4287052206945971 : ℚ) / 1152921504606846976, (-1025164293979799 : ℚ) / 288230376151711744⟩, ⟨(-4332921887852303 : ℚ) / 1152921504606846976, (-1030055300654233 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg4Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
