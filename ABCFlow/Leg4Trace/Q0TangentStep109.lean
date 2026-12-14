/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState110
import ABCFlow.Leg4Data.Q0TangentState109
import ABCFlow.Leg4Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-18464145173053 : ℚ) / 576460752303423488, (-6063862649193 : ℚ) / 576460752303423488⟩, ⟨(-481853479306505 : ℚ) / 1152921504606846976, (-102831893541727 : ℚ) / 288230376151711744⟩, ⟨(-539551746443571 : ℚ) / 1152921504606846976, (-468834089650923 : ℚ) / 1152921504606846976⟩], ![⟨(-14686422415295 : ℚ) / 576460752303423488, (58739418514447 : ℚ) / 1152921504606846976⟩, ⟨(-1669527371853629 : ℚ) / 1152921504606846976, (-1412608095416187 : ℚ) / 1152921504606846976⟩, ⟨(-455340442936127 : ℚ) / 288230376151711744, (-786776531148289 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg4Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
