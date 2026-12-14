/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState67
import ABCFlow.Leg3Data.Q3TangentState66
import ABCFlow.Leg3Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(451417949485793 : ℚ) / 1152921504606846976, (502492988980741 : ℚ) / 1152921504606846976⟩, ⟨(-482375899144871 : ℚ) / 1152921504606846976, (-54361798780101 : ℚ) / 144115188075855872⟩, ⟨(292989180982685 : ℚ) / 1152921504606846976, (86880302585081 : ℚ) / 288230376151711744⟩], ![⟨(2698388821767333 : ℚ) / 1152921504606846976, (23823932482163 : ℚ) / 9007199254740992⟩, ⟨(-206376614726957 : ℚ) / 72057594037927936, (-1479505301497473 : ℚ) / 576460752303423488⟩, ⟨(1080026699716387 : ℚ) / 576460752303423488, (1244298205501927 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg3Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
