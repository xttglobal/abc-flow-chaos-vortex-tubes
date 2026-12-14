/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState48
import ABCFlow.Leg3Data.Q2TangentState47
import ABCFlow.Leg3Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(97913647983361 : ℚ) / 1152921504606846976, (114817337397999 : ℚ) / 1152921504606846976⟩, ⟨(-41289113937117 : ℚ) / 576460752303423488, (-68703858747383 : ℚ) / 1152921504606846976⟩, ⟨(17296400291287 : ℚ) / 288230376151711744, (40949948471729 : ℚ) / 576460752303423488⟩], ![⟨(580154771023661 : ℚ) / 1152921504606846976, (171724144866677 : ℚ) / 288230376151711744⟩, ⟨(-1036679431596981 : ℚ) / 1152921504606846976, (-969331819984123 : ℚ) / 1152921504606846976⟩, ⟨(-25334039410363 : ℚ) / 576460752303423488, (31731788045163 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg3Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
