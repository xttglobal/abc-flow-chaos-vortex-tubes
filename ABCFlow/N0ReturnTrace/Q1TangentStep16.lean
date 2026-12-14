/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState17
import ABCFlow.N0ReturnData.Q1TangentState16
import ABCFlow.N0ReturnTrace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(180094804757 : ℚ) / 144115188075855872, (1675782132613 : ℚ) / 1152921504606846976⟩, ⟨(-274721873245 : ℚ) / 576460752303423488, (-443720685527 : ℚ) / 1152921504606846976⟩, ⟨(941313103981 : ℚ) / 576460752303423488, (1020694358709 : ℚ) / 576460752303423488⟩], ![⟨(-32138522025707 : ℚ) / 288230376151711744, (-55379056980091 : ℚ) / 576460752303423488⟩, ⟨(-431314419801715 : ℚ) / 1152921504606846976, (-404218991807013 : ℚ) / 1152921504606846976⟩, ⟨(-199077684564321 : ℚ) / 576460752303423488, (-370660451106055 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.N0ReturnTrace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
