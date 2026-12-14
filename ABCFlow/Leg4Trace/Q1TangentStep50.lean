/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState51
import ABCFlow.Leg4Data.Q1TangentState50
import ABCFlow.Leg4Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(74587877619547 : ℚ) / 576460752303423488, (87511842356395 : ℚ) / 576460752303423488⟩, ⟨(-134069312829921 : ℚ) / 1152921504606846976, (-55925036574565 : ℚ) / 576460752303423488⟩, ⟨(54611301105607 : ℚ) / 576460752303423488, (16187806299427 : ℚ) / 144115188075855872⟩], ![⟨(390607593591387 : ℚ) / 576460752303423488, (462188949436267 : ℚ) / 576460752303423488⟩, ⟨(-296174569922341 : ℚ) / 288230376151711744, (-1079180173770957 : ℚ) / 1152921504606846976⟩, ⟨(51926043157657 : ℚ) / 288230376151711744, (177526843406337 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg4Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
