/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState99
import ABCFlow.Leg7Data.Q0TangentState98
import ABCFlow.Leg7Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-145454454496285 : ℚ) / 576460752303423488, (-138215979760183 : ℚ) / 576460752303423488⟩, ⟨(-343231253108791 : ℚ) / 288230376151711744, (-1344640590045347 : ℚ) / 1152921504606846976⟩, ⟨(-716031691892831 : ℚ) / 576460752303423488, (-1401377026578641 : ℚ) / 1152921504606846976⟩], ![⟨(-479345748851373 : ℚ) / 576460752303423488, (-229849106233301 : ℚ) / 288230376151711744⟩, ⟨(-4852704626362053 : ℚ) / 1152921504606846976, (-590229406281013 : ℚ) / 144115188075855872⟩, ⟨(-2456662169237405 : ℚ) / 576460752303423488, (-2384778087544703 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg7Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
