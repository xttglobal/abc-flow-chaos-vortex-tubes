/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState123
import ABCFlow.Leg4Data.Q2TangentState122
import ABCFlow.Leg4Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(30869683404911 : ℚ) / 144115188075855872, (294426217960801 : ℚ) / 1152921504606846976⟩, ⟨(41941549790349 : ℚ) / 576460752303423488, (140206481985571 : ℚ) / 1152921504606846976⟩, ⟨(-197090252292747 : ℚ) / 576460752303423488, (-175798965735585 : ℚ) / 576460752303423488⟩], ![⟨(253748512716581 : ℚ) / 288230376151711744, (153238011548949 : ℚ) / 144115188075855872⟩, ⟨(216119885723847 : ℚ) / 576460752303423488, (672218853046243 : ℚ) / 1152921504606846976⟩, ⟨(-198431609382365 : ℚ) / 144115188075855872, (-1376491767488633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg4Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
