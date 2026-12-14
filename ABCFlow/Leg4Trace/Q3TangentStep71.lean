/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState72
import ABCFlow.Leg4Data.Q3TangentState71
import ABCFlow.Leg4Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(157356921160945 : ℚ) / 576460752303423488, (363071697373311 : ℚ) / 1152921504606846976⟩, ⟨(-355619759857419 : ℚ) / 1152921504606846976, (-154812582263213 : ℚ) / 576460752303423488⟩, ⟨(29748608364757 : ℚ) / 288230376151711744, (175796298622469 : ℚ) / 1152921504606846976⟩], ![⟨(95506655255711 : ℚ) / 72057594037927936, (1817435772286353 : ℚ) / 1152921504606846976⟩, ⟨(-1032295182539409 : ℚ) / 576460752303423488, (-1771946689851199 : ℚ) / 1152921504606846976⟩, ⟨(254437747283087 : ℚ) / 288230376151711744, (1316971268280537 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg4Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
