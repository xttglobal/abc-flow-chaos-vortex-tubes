/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState40
import ABCFlow.M0QuadraticData.TangentState39
import ABCFlow.M0QuadraticTrace.Step39

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step39 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(-513393421939 : ℚ) / 18014398509481984, (-14081912725049 : ℚ) / 576460752303423488⟩, ⟨(7541286882699 : ℚ) / 576460752303423488, (9149733720017 : ℚ) / 576460752303423488⟩, ⟨(-11516844962625 : ℚ) / 576460752303423488, (-19736334074917 : ℚ) / 1152921504606846976⟩], ![⟨(154149644410209 : ℚ) / 1152921504606846976, (181033794933913 : ℚ) / 1152921504606846976⟩, ⟨(566573725193457 : ℚ) / 1152921504606846976, (608491771707191 : ℚ) / 1152921504606846976⟩, ⟨(395892298337121 : ℚ) / 576460752303423488, (198658750572387 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts M0QuadraticTrace.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
