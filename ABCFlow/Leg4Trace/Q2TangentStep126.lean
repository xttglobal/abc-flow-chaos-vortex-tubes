/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState127
import ABCFlow.Leg4Data.Q2TangentState126
import ABCFlow.Leg4Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(455905852622073 : ℚ) / 1152921504606846976, (269091165057327 : ℚ) / 576460752303423488⟩, ⟨(319277956335487 : ℚ) / 1152921504606846976, (6275537672133 : ℚ) / 18014398509481984⟩, ⟨(-9758438593841 : ℚ) / 18014398509481984, (-271435525161085 : ℚ) / 576460752303423488⟩], ![⟨(929116471237849 : ℚ) / 576460752303423488, (2230067474810193 : ℚ) / 1152921504606846976⟩, ⟨(1385800927752409 : ℚ) / 1152921504606846976, (437775497623763 : ℚ) / 288230376151711744⟩, ⟨(-2586234460209839 : ℚ) / 1152921504606846976, (-1100169425102865 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg4Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
