/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState16
import ABCFlow.Leg4Data.Q2TangentState15
import ABCFlow.Leg4Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(495723410339 : ℚ) / 576460752303423488, (1172913871787 : ℚ) / 1152921504606846976⟩, ⟨(-268475030875 : ℚ) / 576460752303423488, (-218206939083 : ℚ) / 576460752303423488⟩, ⟨(709251313591 : ℚ) / 576460752303423488, (1528997415315 : ℚ) / 1152921504606846976⟩], ![⟨(-147261996473531 : ℚ) / 1152921504606846976, (-63869463064747 : ℚ) / 576460752303423488⟩, ⟨(-404008309842791 : ℚ) / 1152921504606846976, (-47139338822179 : ℚ) / 144115188075855872⟩, ⟨(-372340901725009 : ℚ) / 1152921504606846976, (-344585574585687 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg4Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
