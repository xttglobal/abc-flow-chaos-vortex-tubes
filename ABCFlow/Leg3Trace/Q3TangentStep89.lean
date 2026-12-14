/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState90
import ABCFlow.Leg3Data.Q3TangentState89
import ABCFlow.Leg3Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-11621499758723 : ℚ) / 288230376151711744, (-9329363223887 : ℚ) / 576460752303423488⟩, ⟨(-621243645550563 : ℚ) / 1152921504606846976, (-68227067237777 : ℚ) / 144115188075855872⟩, ⟨(-658446248636127 : ℚ) / 1152921504606846976, (-586946282063933 : ℚ) / 1152921504606846976⟩], ![⟨(-125251029346201 : ℚ) / 576460752303423488, (-144174191602055 : ℚ) / 1152921504606846976⟩, ⟨(-2593836907805877 : ℚ) / 1152921504606846976, (-2281442872202107 : ℚ) / 1152921504606846976⟩, ⟨(-2554812537954177 : ℚ) / 1152921504606846976, (-561423902640287 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg3Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
