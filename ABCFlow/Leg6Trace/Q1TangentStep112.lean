/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState113
import ABCFlow.Leg6Data.Q1TangentState112
import ABCFlow.Leg6Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(-369096452377161 : ℚ) / 1152921504606846976, (-315148858980537 : ℚ) / 1152921504606846976⟩, ⟨(101101670993069 : ℚ) / 576460752303423488, (62779316083113 : ℚ) / 288230376151711744⟩, ⟨(-147367582275113 : ℚ) / 576460752303423488, (-256100541375509 : ℚ) / 1152921504606846976⟩], ![⟨(1350356639528065 : ℚ) / 1152921504606846976, (1597046836275147 : ℚ) / 1152921504606846976⟩, ⟨(-1914688076103217 : ℚ) / 1152921504606846976, (-1715094950345599 : ℚ) / 1152921504606846976⟩, ⟨(269890114239069 : ℚ) / 576460752303423488, (393805209760451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg6Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
