/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState102
import ABCFlow.N0ReturnData.Q3TangentState101
import ABCFlow.N0ReturnTrace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-204538332419071 : ℚ) / 1152921504606846976, (-87760594912603 : ℚ) / 576460752303423488⟩, ⟨(-977708950446277 : ℚ) / 1152921504606846976, (-218902411728009 : ℚ) / 288230376151711744⟩, ⟨(-261196448374847 : ℚ) / 288230376151711744, (-470937393869861 : ℚ) / 576460752303423488⟩], ![⟨(-322523684410865 : ℚ) / 576460752303423488, (-32961540810779 : ℚ) / 72057594037927936⟩, ⟨(-3558385527806909 : ℚ) / 1152921504606846976, (-24785551964943 : ℚ) / 9007199254740992⟩, ⟨(-230608703792511 : ℚ) / 72057594037927936, (-3306173057565133 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.N0ReturnTrace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
