/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState65
import ABCFlow.Leg3Data.Q3TangentState64
import ABCFlow.Leg3Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(135893088346431 : ℚ) / 288230376151711744, (583040495545537 : ℚ) / 1152921504606846976⟩, ⟨(-552670218332867 : ℚ) / 1152921504606846976, (-129736532834645 : ℚ) / 288230376151711744⟩, ⟨(391762778537983 : ℚ) / 1152921504606846976, (433228762262805 : ℚ) / 1152921504606846976⟩], ![⟨(830225586907825 : ℚ) / 288230376151711744, (3598304782107891 : ℚ) / 1152921504606846976⟩, ⟨(-3810823000973789 : ℚ) / 1152921504606846976, (-3558290901041611 : ℚ) / 1152921504606846976⟩, ⟨(1368924327763197 : ℚ) / 576460752303423488, (2977025146569301 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg3Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
