/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState121
import ABCFlow.Leg3Data.Q1TangentState120
import ABCFlow.Leg3Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(97464637814225 : ℚ) / 576460752303423488, (231777073050681 : ℚ) / 1152921504606846976⟩, ⟨(12522478597967 : ℚ) / 288230376151711744, (94950534730771 : ℚ) / 1152921504606846976⟩, ⟨(-316236420798969 : ℚ) / 1152921504606846976, (-284587577130383 : ℚ) / 1152921504606846976⟩], ![⟨(483533420795601 : ℚ) / 576460752303423488, (72388158014933 : ℚ) / 72057594037927936⟩, ⟨(352933747526679 : ℚ) / 1152921504606846976, (288808753015191 : ℚ) / 576460752303423488⟩, ⟨(-377889213084353 : ℚ) / 288230376151711744, (-1325099920747081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg3Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
