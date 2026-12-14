/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState44
import ABCFlow.N0ReturnData.Q2TangentState43
import ABCFlow.N0ReturnTrace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(60214741589641 : ℚ) / 1152921504606846976, (70431361300701 : ℚ) / 1152921504606846976⟩, ⟨(-45566789751935 : ℚ) / 1152921504606846976, (-37775770829369 : ℚ) / 1152921504606846976⟩, ⟨(10336273811313 : ℚ) / 288230376151711744, (48611695618471 : ℚ) / 1152921504606846976⟩], ![⟨(302692386634581 : ℚ) / 1152921504606846976, (44933726865347 : ℚ) / 144115188075855872⟩, ⟨(-215092785482445 : ℚ) / 288230376151711744, (-838426293183641 : ℚ) / 1152921504606846976⟩, ⟨(-94423488945265 : ℚ) / 288230376151711744, (-308958428797915 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.N0ReturnTrace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
