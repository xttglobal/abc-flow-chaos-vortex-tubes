/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState125
import ABCFlow.Leg4Data.Q2TangentState124
import ABCFlow.Leg4Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(84188083017207 : ℚ) / 288230376151711744, (400350812809491 : ℚ) / 1152921504606846976⟩, ⟨(190577744156027 : ℚ) / 1152921504606846976, (259518823191909 : ℚ) / 1152921504606846976⟩, ⟨(-492048161880007 : ℚ) / 1152921504606846976, (-214964251765107 : ℚ) / 576460752303423488⟩], ![⟨(171996963004739 : ℚ) / 144115188075855872, (1660251324397783 : ℚ) / 1152921504606846976⟩, ⟨(107842197763879 : ℚ) / 144115188075855872, (581575580918965 : ℚ) / 576460752303423488⟩, ⟨(-2015697125039059 : ℚ) / 1152921504606846976, (-1718154591538559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg4Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
