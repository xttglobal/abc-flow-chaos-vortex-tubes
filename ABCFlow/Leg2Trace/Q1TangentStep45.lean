/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState46
import ABCFlow.Leg2Data.Q1TangentState45
import ABCFlow.Leg2Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(76688159897837 : ℚ) / 1152921504606846976, (44922757790933 : ℚ) / 576460752303423488⟩, ⟨(-61484363104651 : ℚ) / 1152921504606846976, (-12766514418143 : ℚ) / 288230376151711744⟩, ⟨(53283383854801 : ℚ) / 1152921504606846976, (62919107408207 : ℚ) / 1152921504606846976⟩], ![⟨(105592453057059 : ℚ) / 288230376151711744, (125182245767459 : ℚ) / 288230376151711744⟩, ⟨(-115813759141099 : ℚ) / 144115188075855872, (-110740422682659 : ℚ) / 144115188075855872⟩, ⟨(-115760965897719 : ℚ) / 576460752303423488, (-142842152276495 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg2Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
