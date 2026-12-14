/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState49
import ABCFlow.Leg4Data.Q2TangentState48
import ABCFlow.Leg4Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(108360786360983 : ℚ) / 1152921504606846976, (31796823846665 : ℚ) / 288230376151711744⟩, ⟨(-93274921342765 : ℚ) / 1152921504606846976, (-19410639619403 : ℚ) / 288230376151711744⟩, ⟨(19427338966203 : ℚ) / 288230376151711744, (92161460864929 : ℚ) / 1152921504606846976⟩], ![⟨(280864587182973 : ℚ) / 576460752303423488, (665917833198883 : ℚ) / 1152921504606846976⟩, ⟨(-500746496073247 : ℚ) / 576460752303423488, (-467644604806015 : ℚ) / 576460752303423488⟩, ⟨(-31317659029437 : ℚ) / 1152921504606846976, (1280220968137 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg4Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
