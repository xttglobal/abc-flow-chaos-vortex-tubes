/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState98
import ABCFlow.Leg4Data.Q2TangentState97
import ABCFlow.Leg4Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-59590461807135 : ℚ) / 288230376151711744, (-52847103451103 : ℚ) / 288230376151711744⟩, ⟨(-1236498671751859 : ℚ) / 1152921504606846976, (-72651907958123 : ℚ) / 72057594037927936⟩, ⟨(-1275696959026951 : ℚ) / 1152921504606846976, (-599103933514185 : ℚ) / 576460752303423488⟩], ![⟨(-200154717903459 : ℚ) / 288230376151711744, (-715793709734749 : ℚ) / 1152921504606846976⟩, ⟨(-1074795773309395 : ℚ) / 288230376151711744, (-2009339004816465 : ℚ) / 576460752303423488⟩, ⟨(-4316282545863663 : ℚ) / 1152921504606846976, (-4016575989492233 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg4Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
