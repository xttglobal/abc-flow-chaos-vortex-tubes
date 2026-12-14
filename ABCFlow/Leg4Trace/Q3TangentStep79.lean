/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState80
import ABCFlow.Leg4Data.Q3TangentState79
import ABCFlow.Leg4Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(36230600805389 : ℚ) / 288230376151711744, (158947252630937 : ℚ) / 1152921504606846976⟩, ⟨(-104407013610289 : ℚ) / 576460752303423488, (-25451612069955 : ℚ) / 144115188075855872⟩, ⟨(-43981165118593 : ℚ) / 288230376151711744, (-71817085747043 : ℚ) / 576460752303423488⟩], ![⟨(65125639071073 : ℚ) / 144115188075855872, (303190702804519 : ℚ) / 576460752303423488⟩, ⟨(-973796831827971 : ℚ) / 1152921504606846976, (-927247958533755 : ℚ) / 1152921504606846976⟩, ⟨(-192553717552481 : ℚ) / 576460752303423488, (-15015109760629 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg4Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
