/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState28
import ABCFlow.Leg8Data.Q3TangentState27
import ABCFlow.Leg8Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(6405629156097 : ℚ) / 1152921504606846976, (7297577435591 : ℚ) / 1152921504606846976⟩, ⟨(-1691713322653 : ℚ) / 1152921504606846976, (-1307187423419 : ℚ) / 1152921504606846976⟩, ⟨(1390298421273 : ℚ) / 288230376151711744, (770307007095 : ℚ) / 144115188075855872⟩], ![⟨(-11492402731305 : ℚ) / 1152921504606846976, (-3600759963999 : ℚ) / 1152921504606846976⟩, ⟨(-717759317232579 : ℚ) / 1152921504606846976, (-694751944971407 : ℚ) / 1152921504606846976⟩, ⟨(-332480084611865 : ℚ) / 576460752303423488, (-10085694980871 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg8Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
