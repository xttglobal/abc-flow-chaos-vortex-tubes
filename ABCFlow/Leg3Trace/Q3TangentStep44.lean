/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState45
import ABCFlow.Leg3Data.Q3TangentState44
import ABCFlow.Leg3Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(30485534804233 : ℚ) / 576460752303423488, (71381074410843 : ℚ) / 1152921504606846976⟩, ⟨(-5938662918433 : ℚ) / 144115188075855872, (-39424456510701 : ℚ) / 1152921504606846976⟩, ⟨(21047213032939 : ℚ) / 576460752303423488, (49613981923311 : ℚ) / 1152921504606846976⟩], ![⟨(10992893696615 : ℚ) / 36028797018963968, (417398089230129 : ℚ) / 1152921504606846976⟩, ⟨(-883524688931051 : ℚ) / 1152921504606846976, (-213563217729625 : ℚ) / 288230376151711744⟩, ⟨(-314435291608379 : ℚ) / 1152921504606846976, (-118600949206009 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg3Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
