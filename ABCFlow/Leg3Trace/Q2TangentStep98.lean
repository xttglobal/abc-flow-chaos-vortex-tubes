/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState99
import ABCFlow.Leg3Data.Q2TangentState98
import ABCFlow.Leg3Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-222389826404593 : ℚ) / 1152921504606846976, (-107347197191763 : ℚ) / 576460752303423488⟩, ⟨(-1055921667223735 : ℚ) / 1152921504606846976, (-1009171062291319 : ℚ) / 1152921504606846976⟩, ⟨(-1103631081379047 : ℚ) / 1152921504606846976, (-265624532972163 : ℚ) / 288230376151711744⟩], ![⟨(-26491451148399 : ℚ) / 36028797018963968, (-796215654295011 : ℚ) / 1152921504606846976⟩, ⟨(-2153846106640575 : ℚ) / 576460752303423488, (-4095220577736059 : ℚ) / 1152921504606846976⟩, ⟨(-4375319274616669 : ℚ) / 1152921504606846976, (-2094925851750445 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg3Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
