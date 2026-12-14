/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState105
import ABCFlow.N0ReturnData.Q2TangentState104
import ABCFlow.N0ReturnTrace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-121058261343797 : ℚ) / 1152921504606846976, (-11334666105831 : ℚ) / 144115188075855872⟩, ⟨(-350933676074349 : ℚ) / 576460752303423488, (-151968127611687 : ℚ) / 288230376151711744⟩, ⟨(-190811262310935 : ℚ) / 288230376151711744, (-665728944918893 : ℚ) / 1152921504606846976⟩], ![⟨(-81489711085561 : ℚ) / 288230376151711744, (-104527650549883 : ℚ) / 576460752303423488⟩, ⟨(-2554754655152113 : ℚ) / 1152921504606846976, (-275380570259615 : ℚ) / 144115188075855872⟩, ⟨(-2686641237401337 : ℚ) / 1152921504606846976, (-2329567401748019 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.N0ReturnTrace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
