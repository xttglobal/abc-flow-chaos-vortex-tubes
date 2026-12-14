/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState31
import ABCFlow.N0ReturnData.Q0TangentState30
import ABCFlow.N0ReturnTrace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(2246811813817 : ℚ) / 288230376151711744, (10299701268947 : ℚ) / 1152921504606846976⟩, ⟨(-3323479062321 : ℚ) / 1152921504606846976, (-2564305227 : ℚ) / 1125899906842624⟩, ⟨(1797214983831 : ℚ) / 288230376151711744, (8030123372581 : ℚ) / 1152921504606846976⟩], ![⟨(12613945587915 : ℚ) / 1152921504606846976, (10936281129909 : ℚ) / 576460752303423488⟩, ⟨(-380751224738429 : ℚ) / 576460752303423488, (-46554972995635 : ℚ) / 72057594037927936⟩, ⟨(-344952166084821 : ℚ) / 576460752303423488, (-679526494542927 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.N0ReturnTrace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
