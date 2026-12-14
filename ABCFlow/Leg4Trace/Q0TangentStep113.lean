/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState114
import ABCFlow.Leg4Data.Q0TangentState113
import ABCFlow.Leg4Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(41375235573163 : ℚ) / 1152921504606846976, (7535472019463 : ℚ) / 144115188075855872⟩, ⟨(-274047548168183 : ℚ) / 1152921504606846976, (-227043474563891 : ℚ) / 1152921504606846976⟩, ⟨(-357649304218057 : ℚ) / 1152921504606846976, (-321760513428331 : ℚ) / 1152921504606846976⟩], ![⟨(237169657892689 : ℚ) / 1152921504606846976, (153124214942849 : ℚ) / 576460752303423488⟩, ⟨(-468558148386793 : ℚ) / 576460752303423488, (-379514783504843 : ℚ) / 576460752303423488⟩, ⟨(-617964909595551 : ℚ) / 576460752303423488, (-277988611462877 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg4Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
