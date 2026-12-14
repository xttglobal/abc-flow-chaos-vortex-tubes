/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState45
import ABCFlow.Leg4Data.Q1TangentState44
import ABCFlow.Leg4Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(57533402207535 : ℚ) / 1152921504606846976, (67374790283573 : ℚ) / 1152921504606846976⟩, ⟨(-44745651896305 : ℚ) / 1152921504606846976, (-37132848528019 : ℚ) / 1152921504606846976⟩, ⟨(9968391609507 : ℚ) / 288230376151711744, (23514708681283 : ℚ) / 576460752303423488⟩], ![⟨(142777423013233 : ℚ) / 576460752303423488, (84897831898375 : ℚ) / 288230376151711744⟩, ⟨(-823665487870265 : ℚ) / 1152921504606846976, (-804234285374119 : ℚ) / 1152921504606846976⟩, ⟨(-361392362531827 : ℚ) / 1152921504606846976, (-146654946237285 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg4Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
