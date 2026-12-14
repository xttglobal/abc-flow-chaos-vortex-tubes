/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState126
import ABCFlow.Leg8Data.Q3TangentState125
import ABCFlow.Leg8Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(253181474598821 : ℚ) / 576460752303423488, (298371666133865 : ℚ) / 576460752303423488⟩, ⟨(181636606944097 : ℚ) / 576460752303423488, (112922790509177 : ℚ) / 288230376151711744⟩, ⟨(-680084534584943 : ℚ) / 1152921504606846976, (-590630162052811 : ℚ) / 1152921504606846976⟩], ![⟨(1044873846885731 : ℚ) / 576460752303423488, (2494078342667773 : ℚ) / 1152921504606846976⟩, ⟨(1599386445021107 : ℚ) / 1152921504606846976, (1989823482110173 : ℚ) / 1152921504606846976⟩, ⟨(-355983892471687 : ℚ) / 144115188075855872, (-1215462824101193 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg8Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
