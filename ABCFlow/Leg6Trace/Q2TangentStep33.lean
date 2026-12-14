/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState34
import ABCFlow.Leg6Data.Q2TangentState33
import ABCFlow.Leg6Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11017562968813 : ℚ) / 1152921504606846976, (6584164075009 : ℚ) / 576460752303423488⟩, ⟨(-39651007009695 : ℚ) / 1152921504606846976, (-18760477701813 : ℚ) / 576460752303423488⟩, ⟨(-7586655259643 : ℚ) / 576460752303423488, (-12466744678209 : ℚ) / 1152921504606846976⟩], ![⟨(-19954554024263 : ℚ) / 144115188075855872, (-109149336767659 : ℚ) / 1152921504606846976⟩, ⟨(925272832134985 : ℚ) / 1152921504606846976, (1016949540473739 : ℚ) / 1152921504606846976⟩, ⟨(292128423039847 : ℚ) / 288230376151711744, (625558232674403 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg6Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
