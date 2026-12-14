/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState93
import ABCFlow.N0ReturnData.Q3TangentState92
import ABCFlow.N0ReturnTrace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-161981798026685 : ℚ) / 1152921504606846976, (-62822696229419 : ℚ) / 576460752303423488⟩, ⟨(-250257863075085 : ℚ) / 288230376151711744, (-450912232081517 : ℚ) / 576460752303423488⟩, ⟨(-516640512892495 : ℚ) / 576460752303423488, (-937177629795217 : ℚ) / 1152921504606846976⟩], ![⟨(-76186768908287 : ℚ) / 144115188075855872, (-244209212390103 : ℚ) / 576460752303423488⟩, ⟨(-3656401629857129 : ℚ) / 1152921504606846976, (-3286471021544707 : ℚ) / 1152921504606846976⟩, ⟨(-3611676487852545 : ℚ) / 1152921504606846976, (-3242889137213125 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.N0ReturnTrace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
