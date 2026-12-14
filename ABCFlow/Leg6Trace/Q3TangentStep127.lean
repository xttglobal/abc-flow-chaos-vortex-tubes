/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState128
import ABCFlow.Leg6Data.Q3TangentState127
import ABCFlow.Leg6Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(-209123658888113 : ℚ) / 288230376151711744, (-187636805608451 : ℚ) / 288230376151711744⟩, ⟨(697673820173323 : ℚ) / 1152921504606846976, (387990857193671 : ℚ) / 576460752303423488⟩, ⟨(-270255167952489 : ℚ) / 576460752303423488, (-445872278799025 : ℚ) / 1152921504606846976⟩], ![⟨(3105131292668539 : ℚ) / 1152921504606846976, (3546615722023441 : ℚ) / 1152921504606846976⟩, ⟨(-3955195890992603 : ℚ) / 1152921504606846976, (-3524343168756663 : ℚ) / 1152921504606846976⟩, ⟨(1280034775884767 : ℚ) / 576460752303423488, (369940729775381 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg6Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
