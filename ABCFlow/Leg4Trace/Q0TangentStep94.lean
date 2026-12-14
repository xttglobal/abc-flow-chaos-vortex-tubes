/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState95
import ABCFlow.Leg4Data.Q0TangentState94
import ABCFlow.Leg4Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-80393975685875 : ℚ) / 576460752303423488, (-125777234252183 : ℚ) / 1152921504606846976⟩, ⟨(-257129711656473 : ℚ) / 288230376151711744, (-14490207701165 : ℚ) / 18014398509481984⟩, ⟨(-1058233186125107 : ℚ) / 1152921504606846976, (-960379634280237 : ℚ) / 1152921504606846976⟩], ![⟨(-71208139525335 : ℚ) / 144115188075855872, (-114374257967489 : ℚ) / 288230376151711744⟩, ⟨(-3556737315820893 : ℚ) / 1152921504606846976, (-1596598533057707 : ℚ) / 576460752303423488⟩, ⟨(-3520510170410913 : ℚ) / 1152921504606846976, (-3158971992566725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg4Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
