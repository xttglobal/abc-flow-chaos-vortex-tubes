/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState99
import ABCFlow.Leg4Data.Q2TangentState98
import ABCFlow.Leg4Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-248647198232977 : ℚ) / 1152921504606846976, (-114442959960097 : ℚ) / 576460752303423488⟩, ⟨(-1248561772201303 : ℚ) / 1152921504606846976, (-150133307105381 : ℚ) / 144115188075855872⟩, ⟨(-323716672705877 : ℚ) / 288230376151711744, (-1241691904552063 : ℚ) / 1152921504606846976⟩], ![⟨(-821609839840375 : ℚ) / 1152921504606846976, (-380719134926001 : ℚ) / 576460752303423488⟩, ⟨(-4338951121446047 : ℚ) / 1152921504606846976, (-1037135637548661 : ℚ) / 288230376151711744⟩, ⟨(-4385911581340871 : ℚ) / 1152921504606846976, (-2084527583691283 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg4Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
