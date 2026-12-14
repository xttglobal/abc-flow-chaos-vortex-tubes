/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState54
import ABCFlow.Leg7Data.Q1TangentState53
import ABCFlow.Leg7Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(277421059018177 : ℚ) / 1152921504606846976, (323583149915311 : ℚ) / 1152921504606846976⟩, ⟨(-64819654706087 : ℚ) / 288230376151711744, (-217828976852313 : ℚ) / 1152921504606846976⟩, ⟨(51233729094911 : ℚ) / 288230376151711744, (60318075555213 : ℚ) / 288230376151711744⟩], ![⟨(364350577706019 : ℚ) / 288230376151711744, (1711131593688229 : ℚ) / 1152921504606846976⟩, ⟨(-470975509452607 : ℚ) / 288230376151711744, (-834874742581147 : ℚ) / 576460752303423488⟩, ⟨(771330097714865 : ℚ) / 1152921504606846976, (1015193965685693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg7Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
