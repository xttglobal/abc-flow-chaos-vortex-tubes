/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState41
import ABCFlow.N0ReturnData.Q1TangentState40
import ABCFlow.N0ReturnTrace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(18977260540519 : ℚ) / 576460752303423488, (44244087352013 : ℚ) / 1152921504606846976⟩, ⟨(-25947482471059 : ℚ) / 1152921504606846976, (-21423060833201 : ℚ) / 1152921504606846976⟩, ⟨(6493392156463 : ℚ) / 288230376151711744, (30246974709531 : ℚ) / 1152921504606846976⟩], ![⟨(90071109003013 : ℚ) / 576460752303423488, (215105609198753 : ℚ) / 1152921504606846976⟩, ⟨(-203726358857339 : ℚ) / 288230376151711744, (-807988968341663 : ℚ) / 1152921504606846976⟩, ⟨(-133705320747217 : ℚ) / 288230376151711744, (-244545688660093 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.N0ReturnTrace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
