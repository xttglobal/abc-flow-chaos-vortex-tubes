/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState91
import ABCFlow.Leg2Data.Q2TangentState90
import ABCFlow.Leg2Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-21413488111415 : ℚ) / 288230376151711744, (-26674969133577 : ℚ) / 576460752303423488⟩, ⟨(-753944930071327 : ℚ) / 1152921504606846976, (-41650100182653 : ℚ) / 72057594037927936⟩, ⟨(-788903537156235 : ℚ) / 1152921504606846976, (-705423402419969 : ℚ) / 1152921504606846976⟩], ![⟨(-190195636670541 : ℚ) / 576460752303423488, (-265307103317097 : ℚ) / 1152921504606846976⟩, ⟨(-2962790149032911 : ℚ) / 1152921504606846976, (-1308813080107141 : ℚ) / 576460752303423488⟩, ⟨(-1458773456063259 : ℚ) / 576460752303423488, (-2576705417104281 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg2Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
