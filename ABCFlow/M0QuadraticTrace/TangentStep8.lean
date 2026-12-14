/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep7
import ABCFlow.M0QuadraticTrace.Step8

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-38281 : ℚ) / 36028797018963968, (38281 : ℚ) / 36028797018963968⟩, ⟨(-1133847 : ℚ) / 1152921504606846976, (1133849 : ℚ) / 1152921504606846976⟩, ⟨(-834277 : ℚ) / 1152921504606846976, (208569 : ℚ) / 288230376151711744⟩], ![⟨(-41824077 : ℚ) / 144115188075855872, (334592615 : ℚ) / 1152921504606846976⟩, ⟨(-311025461 : ℚ) / 1152921504606846976, (38878183 : ℚ) / 144115188075855872⟩, ⟨(-57332447 : ℚ) / 288230376151711744, (114664893 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨M0QuadraticTrace.state9, box9⟩

def step8 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(33706494505 : ℚ) / 1152921504606846976, (97809645083 : ℚ) / 576460752303423488⟩, ⟨(168173262567 : ℚ) / 144115188075855872, (184674287895 : ℚ) / 144115188075855872⟩, ⟨(-1098934284875 : ℚ) / 1152921504606846976, (-524472794951 : ℚ) / 576460752303423488⟩], ![⟨(286126730730847 : ℚ) / 1152921504606846976, (310151110876249 : ℚ) / 1152921504606846976⟩, ⟨(164738833127683 : ℚ) / 1152921504606846976, (101190984171655 : ℚ) / 576460752303423488⟩, ⟨(77253326726577 : ℚ) / 576460752303423488, (183187246392345 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts M0QuadraticTrace.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
