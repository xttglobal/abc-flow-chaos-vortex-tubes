/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState47
import ABCFlow.N0ReturnData.Q2TangentState46
import ABCFlow.N0ReturnTrace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(48216618088595 : ℚ) / 576460752303423488, (113037919925341 : ℚ) / 1152921504606846976⟩, ⟨(-9918788952895 : ℚ) / 144115188075855872, (-16490181618983 : ℚ) / 288230376151711744⟩, ⟨(33754402716881 : ℚ) / 576460752303423488, (39915088741139 : ℚ) / 576460752303423488⟩], ![⟨(501313188816427 : ℚ) / 1152921504606846976, (593888683383209 : ℚ) / 1152921504606846976⟩, ⟨(-122620454158717 : ℚ) / 144115188075855872, (-231823701691109 : ℚ) / 288230376151711744⟩, ⟨(-17862233845681 : ℚ) / 144115188075855872, (-41465978729157 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.N0ReturnTrace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
