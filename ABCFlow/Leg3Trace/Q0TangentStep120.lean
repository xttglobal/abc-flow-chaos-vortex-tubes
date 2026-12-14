/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState121
import ABCFlow.Leg3Data.Q0TangentState120
import ABCFlow.Leg3Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(195047594321581 : ℚ) / 1152921504606846976, (231894364567581 : ℚ) / 1152921504606846976⟩, ⟨(25210263184807 : ℚ) / 576460752303423488, (95264993143777 : ℚ) / 1152921504606846976⟩, ⟨(-158117082057227 : ℚ) / 576460752303423488, (-71142306648163 : ℚ) / 288230376151711744⟩], ![⟨(60278327834571 : ℚ) / 72057594037927936, (1154979361407227 : ℚ) / 1152921504606846976⟩, ⟨(353699499482355 : ℚ) / 1152921504606846976, (288784021929951 : ℚ) / 576460752303423488⟩, ⟨(-753303467050951 : ℚ) / 576460752303423488, (-1320629698435199 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg3Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
