/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState27
import ABCFlow.N0ReturnData.Q2TangentState26
import ABCFlow.N0ReturnTrace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5313610019881 : ℚ) / 1152921504606846976, (3022178224753 : ℚ) / 576460752303423488⟩, ⟨(-1238365555651 : ℚ) / 1152921504606846976, (-237841342209 : ℚ) / 288230376151711744⟩, ⟨(4743526230547 : ℚ) / 1152921504606846976, (2623646728011 : ℚ) / 576460752303423488⟩], ![⟨(-1204308076203 : ℚ) / 72057594037927936, (-5693851040609 : ℚ) / 576460752303423488⟩, ⟨(-21660225312315 : ℚ) / 36028797018963968, (-334515191237525 : ℚ) / 576460752303423488⟩, ⟨(-322079693298213 : ℚ) / 576460752303423488, (-622975198521227 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.N0ReturnTrace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
