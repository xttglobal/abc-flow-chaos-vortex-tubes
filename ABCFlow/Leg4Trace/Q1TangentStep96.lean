/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState97
import ABCFlow.Leg4Data.Q1TangentState96
import ABCFlow.Leg4Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-109458755981111 : ℚ) / 576460752303423488, (-93487783637171 : ℚ) / 576460752303423488⟩, ⟨(-297574729012207 : ℚ) / 288230376151711744, (-274711055387493 : ℚ) / 288230376151711744⟩, ⟨(-1223914134172351 : ℚ) / 1152921504606846976, (-1131602737763435 : ℚ) / 1152921504606846976⟩], ![⟨(-744209094966343 : ℚ) / 1152921504606846976, (-642972625920601 : ℚ) / 1152921504606846976⟩, ⟨(-257613840244523 : ℚ) / 72057594037927936, (-3784935891994283 : ℚ) / 1152921504606846976⟩, ⟨(-4113251763709347 : ℚ) / 1152921504606846976, (-941382602764217 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg4Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
