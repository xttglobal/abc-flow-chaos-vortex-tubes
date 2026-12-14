/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState21
import ABCFlow.Leg4Data.Q0TangentState20
import ABCFlow.Leg4Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1020011924531 : ℚ) / 576460752303423488, (1157300723587 : ℚ) / 576460752303423488⟩, ⟨(-71135477953 : ℚ) / 288230376151711744, (-269156185105 : ℚ) / 1152921504606846976⟩, ⟨(2164026263939 : ℚ) / 1152921504606846976, (2376537669513 : ℚ) / 1152921504606846976⟩], ![⟨(-9415185432837 : ℚ) / 144115188075855872, (-31938361003401 : ℚ) / 576460752303423488⟩, ⟨(-270440804939905 : ℚ) / 576460752303423488, (-64145338354733 : ℚ) / 144115188075855872⟩, ⟨(-127008540434889 : ℚ) / 288230376151711744, (-480839320488451 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg4Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
