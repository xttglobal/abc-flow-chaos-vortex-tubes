/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState44
import ABCFlow.Leg4Data.Q1TangentState43
import ABCFlow.Leg4Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(49204016777965 : ℚ) / 1152921504606846976, (57565814872615 : ℚ) / 1152921504606846976⟩, ⟨(-37161657121205 : ℚ) / 1152921504606846976, (-3851376974597 : ℚ) / 144115188075855872⟩, ⟨(16956475415535 : ℚ) / 576460752303423488, (39900707065955 : ℚ) / 1152921504606846976⟩], ![⟨(240688801087823 : ℚ) / 1152921504606846976, (286601540633673 : ℚ) / 1152921504606846976⟩, ⟨(-805520131990677 : ℚ) / 1152921504606846976, (-792670132590523 : ℚ) / 1152921504606846976⟩, ⟨(-421355768598899 : ℚ) / 1152921504606846976, (-180548084377237 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg4Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
