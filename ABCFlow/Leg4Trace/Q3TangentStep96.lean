/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState97
import ABCFlow.Leg4Data.Q3TangentState96
import ABCFlow.Leg4Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-218888133027403 : ℚ) / 1152921504606846976, (-186817875399851 : ℚ) / 1152921504606846976⟩, ⟨(-1191416923440319 : ℚ) / 1152921504606846976, (-549772226971475 : ℚ) / 576460752303423488⟩, ⟨(-1225004628480953 : ℚ) / 1152921504606846976, (-283079067083931 : ℚ) / 288230376151711744⟩], ![⟨(-376022353536643 : ℚ) / 576460752303423488, (-649245871344123 : ℚ) / 1152921504606846976⟩, ⟨(-520939140029191 : ℚ) / 144115188075855872, (-3825876382623859 : ℚ) / 1152921504606846976⟩, ⟨(-2079829403510413 : ℚ) / 576460752303423488, (-3807275777295435 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg4Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
