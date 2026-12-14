/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState111
import ABCFlow.Leg6Data.Q3TangentState110
import ABCFlow.Leg6Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-270133912600851 : ℚ) / 1152921504606846976, (-230104046691361 : ℚ) / 1152921504606846976⟩, ⟨(125976024917055 : ℚ) / 1152921504606846976, (161635792008187 : ℚ) / 1152921504606846976⟩, ⟨(-112389658080091 : ℚ) / 576460752303423488, (-197364601871133 : ℚ) / 1152921504606846976⟩], ![⟨(977002031721779 : ℚ) / 1152921504606846976, (1159379529196947 : ℚ) / 1152921504606846976⟩, ⟨(-1571784544510099 : ℚ) / 1152921504606846976, (-1439332307743691 : ℚ) / 1152921504606846976⟩, ⟨(145114105044291 : ℚ) / 1152921504606846976, (168667972168985 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg6Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
