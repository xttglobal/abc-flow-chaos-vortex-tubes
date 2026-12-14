/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState45
import ABCFlow.Leg2Data.Q3TangentState44
import ABCFlow.Leg2Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(32739783731307 : ℚ) / 576460752303423488, (19164292949791 : ℚ) / 288230376151711744⟩, ⟨(-3189666414719 : ℚ) / 72057594037927936, (-21174892565581 : ℚ) / 576460752303423488⟩, ⟨(45189618638857 : ℚ) / 1152921504606846976, (53258303379373 : ℚ) / 1152921504606846976⟩], ![⟨(358557949869761 : ℚ) / 1152921504606846976, (425380005716731 : ℚ) / 1152921504606846976⟩, ⟨(-222396365536755 : ℚ) / 288230376151711744, (-53705420047889 : ℚ) / 72057594037927936⟩, ⟨(-154748192135079 : ℚ) / 576460752303423488, (-115661110799189 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg2Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
