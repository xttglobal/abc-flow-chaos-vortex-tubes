/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState111
import ABCFlow.Leg6Data.Q1TangentState110
import ABCFlow.Leg6Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-135405180949649 : ℚ) / 576460752303423488, (-230685779487697 : ℚ) / 1152921504606846976⟩, ⟨(126599019724263 : ℚ) / 1152921504606846976, (10146790890319 : ℚ) / 72057594037927936⟩, ⟨(-225198202547117 : ℚ) / 1152921504606846976, (-98850168035619 : ℚ) / 576460752303423488⟩], ![⟨(243970003501065 : ℚ) / 288230376151711744, (1158031360569343 : ℚ) / 1152921504606846976⟩, ⟨(-1569159542820929 : ℚ) / 1152921504606846976, (-718370868447595 : ℚ) / 576460752303423488⟩, ⟨(146841615865105 : ℚ) / 1152921504606846976, (169412822327977 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg6Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
