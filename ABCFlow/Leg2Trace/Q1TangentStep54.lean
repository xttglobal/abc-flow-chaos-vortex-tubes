/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState55
import ABCFlow.Leg2Data.Q1TangentState54
import ABCFlow.Leg2Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(312597071794125 : ℚ) / 1152921504606846976, (361047291147117 : ℚ) / 1152921504606846976⟩, ⟨(-150532571784493 : ℚ) / 576460752303423488, (-31975596073249 : ℚ) / 144115188075855872⟩, ⟨(117760227773383 : ℚ) / 576460752303423488, (137046762579487 : ℚ) / 576460752303423488⟩], ![⟨(910247351542307 : ℚ) / 576460752303423488, (528498254779333 : ℚ) / 288230376151711744⟩, ⟨(-1105952487621045 : ℚ) / 576460752303423488, (-973155708400873 : ℚ) / 576460752303423488⟩, ⟨(1184414479934761 : ℚ) / 1152921504606846976, (730942829655253 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg2Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
