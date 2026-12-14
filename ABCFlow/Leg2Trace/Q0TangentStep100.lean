/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState101
import ABCFlow.Leg2Data.Q0TangentState100
import ABCFlow.Leg2Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-210885471398021 : ℚ) / 1152921504606846976, (-187485373516495 : ℚ) / 1152921504606846976⟩, ⟨(-247332619725975 : ℚ) / 288230376151711744, (-112469878792739 : ℚ) / 144115188075855872⟩, ⟨(-1050080585698625 : ℚ) / 1152921504606846976, (-961905167172911 : ℚ) / 1152921504606846976⟩], ![⟨(-361578224937023 : ℚ) / 576460752303423488, (-618383741152557 : ℚ) / 1152921504606846976⟩, ⟨(-3810692573795717 : ℚ) / 1152921504606846976, (-3449698403637069 : ℚ) / 1152921504606846976⟩, ⟨(-1963665245942605 : ℚ) / 576460752303423488, (-3576237556875307 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg2Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
