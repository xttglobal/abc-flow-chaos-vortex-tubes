/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState40
import ABCFlow.N0ReturnData.Q3TangentState39
import ABCFlow.N0ReturnTrace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(16295728471745 : ℚ) / 576460752303423488, (37940291388587 : ℚ) / 1152921504606846976⟩, ⟨(-10704946358461 : ℚ) / 576460752303423488, (-4410513282971 : ℚ) / 288230376151711744⟩, ⟨(22383529438211 : ℚ) / 1152921504606846976, (12981528704229 : ℚ) / 576460752303423488⟩], ![⟨(151577241179829 : ℚ) / 1152921504606846976, (45389747836719 : ℚ) / 288230376151711744⟩, ⟨(-810618775218811 : ℚ) / 1152921504606846976, (-201478488199301 : ℚ) / 288230376151711744⟩, ⟨(-574417996400375 : ℚ) / 1152921504606846976, (-535077935867561 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.N0ReturnTrace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
