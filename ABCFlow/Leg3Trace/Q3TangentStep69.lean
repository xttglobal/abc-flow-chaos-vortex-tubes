/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState70
import ABCFlow.Leg3Data.Q3TangentState69
import ABCFlow.Leg3Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(39556452440795 : ℚ) / 144115188075855872, (363242539363539 : ℚ) / 1152921504606846976⟩, ⟨(-44003270827681 : ℚ) / 144115188075855872, (-153765819721155 : ℚ) / 576460752303423488⟩, ⟨(69571517926509 : ℚ) / 576460752303423488, (192330451560095 : ℚ) / 1152921504606846976⟩], ![⟨(1789566972203943 : ℚ) / 1152921504606846976, (2109741392463089 : ℚ) / 1152921504606846976⟩, ⟨(-296504258304271 : ℚ) / 144115188075855872, (-128132519135257 : ℚ) / 72057594037927936⟩, ⟨(622607383747923 : ℚ) / 576460752303423488, (195745041290649 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg3Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
