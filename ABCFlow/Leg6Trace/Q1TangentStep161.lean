/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState162
import ABCFlow.Leg6Data.Q1TangentState161
import ABCFlow.Leg6Trace.Q1Step161

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step161 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step161
  inputBox := box161
  outputBox := box162
  tubeBox := ![![⟨(309396615389831 : ℚ) / 1152921504606846976, (176525676104671 : ℚ) / 576460752303423488⟩, ⟨(1534878649454223 : ℚ) / 1152921504606846976, (852294614693549 : ℚ) / 576460752303423488⟩, ⟨(410370759316097 : ℚ) / 288230376151711744, (1811648423199949 : ℚ) / 1152921504606846976⟩], ![⟨(-716406790300953 : ℚ) / 1152921504606846976, (-569911162581647 : ℚ) / 1152921504606846976⟩, ⟨(-4300170919873805 : ℚ) / 1152921504606846976, (-1912161506266255 : ℚ) / 576460752303423488⟩, ⟨(-2155016305901423 : ℚ) / 576460752303423488, (-479624924507727 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step161_accepted : step161.check = true := by
  apply step161.check_of_parts ABCFlow.Leg6Trace.Q1.step161_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
