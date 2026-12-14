/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState92
import ABCFlow.Leg8Data.Q0TangentState91
import ABCFlow.Leg8Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-133556194616855 : ℚ) / 1152921504606846976, (-23695360488375 : ℚ) / 288230376151711744⟩, ⟨(-963352909475637 : ℚ) / 1152921504606846976, (-858015268265169 : ℚ) / 1152921504606846976⟩, ⟨(-62522729859937 : ℚ) / 72057594037927936, (-449407449030019 : ℚ) / 576460752303423488⟩], ![⟨(-487849598488323 : ℚ) / 1152921504606846976, (-92129138856403 : ℚ) / 288230376151711744⟩, ⟨(-1642193035358235 : ℚ) / 576460752303423488, (-2920455903604693 : ℚ) / 1152921504606846976⟩, ⟨(-404476824187391 : ℚ) / 144115188075855872, (-1437058242353795 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg8Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
