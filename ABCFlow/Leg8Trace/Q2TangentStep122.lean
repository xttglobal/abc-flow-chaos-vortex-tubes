/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState123
import ABCFlow.Leg8Data.Q2TangentState122
import ABCFlow.Leg8Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(322775068066129 : ℚ) / 1152921504606846976, (384469534163081 : ℚ) / 1152921504606846976⟩, ⟨(82915978753139 : ℚ) / 576460752303423488, (58431714141219 : ℚ) / 288230376151711744⟩, ⟨(-238368702139109 : ℚ) / 576460752303423488, (-417008637704279 : ℚ) / 1152921504606846976⟩], ![⟨(10411310952393 : ℚ) / 9007199254740992, (802039881644959 : ℚ) / 576460752303423488⟩, ⟨(392630950645711 : ℚ) / 576460752303423488, (1077043210574677 : ℚ) / 1152921504606846976⟩, ⟨(-976838408578649 : ℚ) / 576460752303423488, (-835203022536247 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg8Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
