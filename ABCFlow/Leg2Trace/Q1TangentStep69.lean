/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState70
import ABCFlow.Leg2Data.Q1TangentState69
import ABCFlow.Leg2Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(164497372229831 : ℚ) / 576460752303423488, (94443787050369 : ℚ) / 288230376151711744⟩, ⟨(-365991399488269 : ℚ) / 1152921504606846976, (-319605350535867 : ℚ) / 1152921504606846976⟩, ⟨(139760421054903 : ℚ) / 1152921504606846976, (195490869346261 : ℚ) / 1152921504606846976⟩], ![⟨(218584004362083 : ℚ) / 144115188075855872, (2063796424921233 : ℚ) / 1152921504606846976⟩, ⟨(-581802027820305 : ℚ) / 288230376151711744, (-1005023552058089 : ℚ) / 576460752303423488⟩, ⟨(1203315455956153 : ℚ) / 1152921504606846976, (1520052220079899 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg2Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
