/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState56
import ABCFlow.Leg3Data.Q0TangentState55
import ABCFlow.Leg3Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(84167706399479 : ℚ) / 288230376151711744, (96561467775069 : ℚ) / 288230376151711744⟩, ⟨(-327851304803125 : ℚ) / 1152921504606846976, (-35076856951837 : ℚ) / 144115188075855872⟩, ⟨(127918973840559 : ℚ) / 576460752303423488, (147750073155507 : ℚ) / 576460752303423488⟩], ![⟨(2067957357812971 : ℚ) / 1152921504606846976, (2384405611628859 : ℚ) / 1152921504606846976⟩, ⟨(-616151693328957 : ℚ) / 288230376151711744, (-2170132811982445 : ℚ) / 1152921504606846976⟩, ⟨(1426755251160147 : ℚ) / 1152921504606846976, (215653528883863 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg3Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
