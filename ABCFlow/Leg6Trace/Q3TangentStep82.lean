/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState83
import ABCFlow.Leg6Data.Q3TangentState82
import ABCFlow.Leg6Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(-2457971739545 : ℚ) / 144115188075855872, (-4331827247805 : ℚ) / 288230376151711744⟩, ⟨(-59622980874711 : ℚ) / 1152921504606846976, (-58889654475927 : ℚ) / 1152921504606846976⟩, ⟨(-10591717839493 : ℚ) / 288230376151711744, (-36982740728621 : ℚ) / 1152921504606846976⟩], ![⟨(-108696356172119 : ℚ) / 1152921504606846976, (-40946648018937 : ℚ) / 576460752303423488⟩, ⟨(-857342749054455 : ℚ) / 1152921504606846976, (-52620452453093 : ℚ) / 72057594037927936⟩, ⟨(-78530905391319 : ℚ) / 144115188075855872, (-282614262737319 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg6Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
