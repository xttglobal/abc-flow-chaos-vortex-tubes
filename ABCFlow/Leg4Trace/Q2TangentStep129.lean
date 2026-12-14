/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState130
import ABCFlow.Leg4Data.Q2TangentState129
import ABCFlow.Leg4Trace.Q2Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(626675609526797 : ℚ) / 1152921504606846976, (642406983609207 : ℚ) / 1152921504606846976⟩, ⟨(488962657960723 : ℚ) / 1152921504606846976, (251361145396571 : ℚ) / 576460752303423488⟩, ⟨(-362316504682889 : ℚ) / 576460752303423488, (-88481786603293 : ℚ) / 144115188075855872⟩], ![⟨(2556293438777479 : ℚ) / 1152921504606846976, (332743671964647 : ℚ) / 144115188075855872⟩, ⟨(2079984800374333 : ℚ) / 1152921504606846976, (2170214938399267 : ℚ) / 1152921504606846976⟩, ⟨(-3014786676127833 : ℚ) / 1152921504606846976, (-2900192012756891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg4Trace.Q2.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
