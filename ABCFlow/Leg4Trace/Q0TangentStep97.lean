/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState98
import ABCFlow.Leg4Data.Q0TangentState97
import ABCFlow.Leg4Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-119106364257911 : ℚ) / 576460752303423488, (-211395819456601 : ℚ) / 1152921504606846976⟩, ⟨(-1234762980815329 : ℚ) / 1152921504606846976, (-1161248504403307 : ℚ) / 1152921504606846976⟩, ⟨(-318503994599077 : ℚ) / 288230376151711744, (-1197042214530575 : ℚ) / 1152921504606846976⟩], ![⟨(-395763130949921 : ℚ) / 576460752303423488, (-88523081806903 : ℚ) / 144115188075855872⟩, ⟨(-8300562081239 : ℚ) / 2251799813685248, (-3973978826145749 : ℚ) / 1152921504606846976⟩, ⟨(-1066537489510345 : ℚ) / 288230376151711744, (-3971049272576785 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg4Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
