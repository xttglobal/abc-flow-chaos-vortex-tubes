/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState47
import ABCFlow.Leg6Data.Q1TangentState46
import ABCFlow.Leg6Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(7460682832051 : ℚ) / 1152921504606846976, (9448740615861 : ℚ) / 1152921504606846976⟩, ⟨(-24688350734333 : ℚ) / 1152921504606846976, (-11853341825563 : ℚ) / 576460752303423488⟩, ⟨(6999349687803 : ℚ) / 576460752303423488, (994856883687 : ℚ) / 72057594037927936⟩], ![⟨(158542137584815 : ℚ) / 1152921504606846976, (169742691795715 : ℚ) / 1152921504606846976⟩, ⟨(-3402861627183 : ℚ) / 288230376151711744, (33240652684877 : ℚ) / 1152921504606846976⟩, ⟨(61923266456481 : ℚ) / 144115188075855872, (513966526805137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg6Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
