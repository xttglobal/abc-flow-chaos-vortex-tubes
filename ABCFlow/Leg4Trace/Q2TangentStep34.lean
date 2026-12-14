/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState35
import ABCFlow.Leg4Data.Q2TangentState34
import ABCFlow.Leg4Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(3191942592977 : ℚ) / 288230376151711744, (14399356789 : ℚ) / 1125899906842624⟩, ⟨(-101352213117 : ℚ) / 18014398509481984, (-5257643701831 : ℚ) / 1152921504606846976⟩, ⟨(9316619581131 : ℚ) / 1152921504606846976, (1321864392961 : ℚ) / 144115188075855872⟩], ![⟨(20380452266475 : ℚ) / 576460752303423488, (26351553261283 : ℚ) / 576460752303423488⟩, ⟨(-196478134110951 : ℚ) / 288230376151711744, (-389780409479237 : ℚ) / 576460752303423488⟩, ⟨(-692803266740601 : ℚ) / 1152921504606846976, (-682733441236755 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg4Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
