/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState170
import ABCFlow.Leg6Data.Q3TangentState169
import ABCFlow.Leg6Trace.Q3Step169

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step169 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step169
  inputBox := box169
  outputBox := box170
  tubeBox := ![![⟨(294946370455 : ℚ) / 288230376151711744, (19105993335301 : ℚ) / 576460752303423488⟩, ⟨(571448057455649 : ℚ) / 1152921504606846976, (673451283648985 : ℚ) / 1152921504606846976⟩, ⟨(644267478582879 : ℚ) / 1152921504606846976, (187035619457437 : ℚ) / 288230376151711744⟩], ![⟨(127293635064877 : ℚ) / 1152921504606846976, (228376891726503 : ℚ) / 1152921504606846976⟩, ⟨(-1760881196464003 : ℚ) / 1152921504606846976, (-1472032079481443 : ℚ) / 1152921504606846976⟩, ⟨(-895231408511193 : ℚ) / 576460752303423488, (-1514197116410797 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step169_accepted : step169.check = true := by
  apply step169.check_of_parts ABCFlow.Leg6Trace.Q3.step169_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
