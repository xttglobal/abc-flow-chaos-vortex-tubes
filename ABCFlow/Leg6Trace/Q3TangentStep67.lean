/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState68
import ABCFlow.Leg6Data.Q3TangentState67
import ABCFlow.Leg6Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(-31414859420083 : ℚ) / 288230376151711744, (-119166675814427 : ℚ) / 1152921504606846976⟩, ⟨(-76751868761897 : ℚ) / 576460752303423488, (-72961694684111 : ℚ) / 576460752303423488⟩, ⟨(49742243778425 : ℚ) / 576460752303423488, (109472151472189 : ℚ) / 1152921504606846976⟩], ![⟨(-555295815928209 : ℚ) / 576460752303423488, (-131258768496671 : ℚ) / 144115188075855872⟩, ⟨(-195715671624459 : ℚ) / 144115188075855872, (-1500989613442589 : ℚ) / 1152921504606846976⟩, ⟨(236405786918713 : ℚ) / 288230376151711744, (132641697721683 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg6Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
