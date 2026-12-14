/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState17
import ABCFlow.Leg3Data.Q3TangentState16
import ABCFlow.Leg3Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(155948033369 : ℚ) / 144115188075855872, (725553471023 : ℚ) / 576460752303423488⟩, ⟨(-476480411159 : ℚ) / 1152921504606846976, (-384966127797 : ℚ) / 1152921504606846976⟩, ⟨(814838664479 : ℚ) / 576460752303423488, (441778873225 : ℚ) / 288230376151711744⟩], ![⟨(-128616711388517 : ℚ) / 1152921504606846976, (-27708779763199 : ℚ) / 288230376151711744⟩, ⟨(-215680457503245 : ℚ) / 576460752303423488, (-404243683939325 : ℚ) / 1152921504606846976⟩, ⟨(-398400996181643 : ℚ) / 1152921504606846976, (-370888418241777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg3Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
