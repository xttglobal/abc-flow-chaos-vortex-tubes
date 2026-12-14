/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState83
import ABCFlow.Leg6Data.Q2TangentState82
import ABCFlow.Leg6Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(-9823107615635 : ℚ) / 576460752303423488, (-8657056759563 : ℚ) / 576460752303423488⟩, ⟨(-59595718382243 : ℚ) / 1152921504606846976, (-58864371391491 : ℚ) / 1152921504606846976⟩, ⟨(-21189524364935 : ℚ) / 576460752303423488, (-37000433332799 : ℚ) / 1152921504606846976⟩], ![⟨(-54157582632043 : ℚ) / 576460752303423488, (-40793809078877 : ℚ) / 576460752303423488⟩, ⟨(-856673528099599 : ℚ) / 1152921504606846976, (-841243832710941 : ℚ) / 1152921504606846976⟩, ⟨(-157050931561607 : ℚ) / 288230376151711744, (-565293589769995 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg6Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
