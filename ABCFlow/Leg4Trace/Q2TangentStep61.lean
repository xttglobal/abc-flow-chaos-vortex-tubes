/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState62
import ABCFlow.Leg4Data.Q2TangentState61
import ABCFlow.Leg4Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(318383528940611 : ℚ) / 576460752303423488, (171118652767897 : ℚ) / 288230376151711744⟩, ⟨(-316113928288033 : ℚ) / 576460752303423488, (-580864751539237 : ℚ) / 1152921504606846976⟩, ⟨(250984298995739 : ℚ) / 576460752303423488, (33763567545983 : ℚ) / 72057594037927936⟩], ![⟨(432030489460411 : ℚ) / 144115188075855872, (1863358694135409 : ℚ) / 576460752303423488⟩, ⟨(-3837182669370231 : ℚ) / 1152921504606846976, (-221914477227933 : ℚ) / 72057594037927936⟩, ⟨(706457782429433 : ℚ) / 288230376151711744, (1545679604131895 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg4Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
