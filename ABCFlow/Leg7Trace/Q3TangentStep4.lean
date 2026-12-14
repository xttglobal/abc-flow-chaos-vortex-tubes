/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState5
import ABCFlow.Leg7Data.Q3TangentState4
import ABCFlow.Leg7Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-362343969133 : ℚ) / 576460752303423488, (-80347674035 : ℚ) / 144115188075855872⟩, ⟨(-2068648452409 : ℚ) / 1152921504606846976, (-507228316565 : ℚ) / 288230376151711744⟩, ⟨(419666333617 : ℚ) / 576460752303423488, (1026675079363 : ℚ) / 1152921504606846976⟩], ![⟨(-1449481774167 : ℚ) / 4503599627370496, (-90556172353207 : ℚ) / 288230376151711744⟩, ⟨(-13264271748941 : ℚ) / 288230376151711744, (-5115233481993 : ℚ) / 1152921504606846976⟩, ⟨(-80425815369591 : ℚ) / 1152921504606846976, (-30307111407315 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg7Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
