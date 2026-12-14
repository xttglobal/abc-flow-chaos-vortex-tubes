/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState19
import ABCFlow.Leg6Data.Q0TangentState18
import ABCFlow.Leg6Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(-17976914491761 : ℚ) / 1152921504606846976, (-17757210176361 : ℚ) / 1152921504606846976⟩, ⟨(-1471619286687 : ℚ) / 72057594037927936, (-22077937216151 : ℚ) / 1152921504606846976⟩, ⟨(-2613886882831 : ℚ) / 1152921504606846976, (-1641527624507 : ℚ) / 1152921504606846976⟩], ![⟨(-166863960617817 : ℚ) / 1152921504606846976, (-148143888297561 : ℚ) / 1152921504606846976⟩, ⟨(318471316772949 : ℚ) / 1152921504606846976, (90713896045821 : ℚ) / 288230376151711744⟩, ⟨(430922329501655 : ℚ) / 1152921504606846976, (489931394828205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg6Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
