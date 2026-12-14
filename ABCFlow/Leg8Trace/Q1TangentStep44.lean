/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState45
import ABCFlow.Leg8Data.Q1TangentState44
import ABCFlow.Leg8Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(4654021857085 : ℚ) / 72057594037927936, (87169549045231 : ℚ) / 1152921504606846976⟩, ⟨(-57910649732827 : ℚ) / 1152921504606846976, (-24027712413563 : ℚ) / 576460752303423488⟩, ⟨(12833983087307 : ℚ) / 288230376151711744, (1890455990599 : ℚ) / 36028797018963968⟩], ![⟨(355226925888811 : ℚ) / 1152921504606846976, (105370780081045 : ℚ) / 288230376151711744⟩, ⟨(-446450552699369 : ℚ) / 576460752303423488, (-863248697241951 : ℚ) / 1152921504606846976⟩, ⟨(-319091227896149 : ℚ) / 1152921504606846976, (-120647627620977 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg8Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
