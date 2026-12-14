/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState48
import ABCFlow.Leg6Data.Q0TangentState47
import ABCFlow.Leg6Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(1291136211857 : ℚ) / 288230376151711744, (1868080863263 : ℚ) / 288230376151711744⟩, ⟨(-26124435170411 : ℚ) / 1152921504606846976, (-3085726546191 : ℚ) / 144115188075855872⟩, ⟨(7955955395881 : ℚ) / 576460752303423488, (9006851866689 : ℚ) / 576460752303423488⟩], ![⟨(142982602411093 : ℚ) / 1152921504606846976, (79498917411881 : ℚ) / 576460752303423488⟩, ⟨(-57977922751031 : ℚ) / 1152921504606846976, (-1547279907511 : ℚ) / 144115188075855872⟩, ⟨(243811135382835 : ℚ) / 576460752303423488, (500881878784039 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg6Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
