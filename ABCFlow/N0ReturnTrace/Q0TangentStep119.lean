/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState120
import ABCFlow.N0ReturnData.Q0TangentState119
import ABCFlow.N0ReturnTrace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(192770974322337 : ℚ) / 1152921504606846976, (114884983697743 : ℚ) / 576460752303423488⟩, ⟨(20401834804725 : ℚ) / 1152921504606846976, (4215649924009 : ℚ) / 72057594037927936⟩, ⟨(-330325422586413 : ℚ) / 1152921504606846976, (-75266337069995 : ℚ) / 288230376151711744⟩], ![⟨(852743118264713 : ℚ) / 1152921504606846976, (511046774128997 : ℚ) / 576460752303423488⟩, ⟨(200969303531501 : ℚ) / 1152921504606846976, (408514572913389 : ℚ) / 1152921504606846976⟩, ⟨(-1382556447706033 : ℚ) / 1152921504606846976, (-306330187209767 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.N0ReturnTrace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
