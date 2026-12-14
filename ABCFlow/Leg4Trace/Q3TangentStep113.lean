/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState114
import ABCFlow.Leg4Data.Q3TangentState113
import ABCFlow.Leg4Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(10254400906919 : ℚ) / 288230376151711744, (60002909079309 : ℚ) / 1152921504606846976⟩, ⟨(-275958551156899 : ℚ) / 1152921504606846976, (-228694391923969 : ℚ) / 1152921504606846976⟩, ⟨(-359397711458239 : ℚ) / 1152921504606846976, (-161587402819009 : ℚ) / 576460752303423488⟩], ![⟨(238362449505895 : ℚ) / 1152921504606846976, (77166898676311 : ℚ) / 288230376151711744⟩, ⟨(-119808265181727 : ℚ) / 144115188075855872, (-388463997180721 : ℚ) / 576460752303423488⟩, ⟨(-630218387862975 : ℚ) / 576460752303423488, (-566651074951887 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg4Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
