/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState104
import ABCFlow.Leg4Data.Q1TangentState103
import ABCFlow.Leg4Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-48719822963311 : ℚ) / 288230376151711744, (-166125662879505 : ℚ) / 1152921504606846976⟩, ⟨(-123472289612223 : ℚ) / 144115188075855872, (-441826378942771 : ℚ) / 576460752303423488⟩, ⟨(-526398023127901 : ℚ) / 576460752303423488, (-948130466699569 : ℚ) / 1152921504606846976⟩], ![⟨(-294650185117915 : ℚ) / 576460752303423488, (-477881856325523 : ℚ) / 1152921504606846976⟩, ⟨(-3422319691482031 : ℚ) / 1152921504606846976, (-380256483476915 : ℚ) / 144115188075855872⟩, ⟨(-1776071602085767 : ℚ) / 576460752303423488, (-3174384613840609 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg4Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
