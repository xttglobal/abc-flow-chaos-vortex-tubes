/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState23
import ABCFlow.Leg3Data.Q0TangentState22
import ABCFlow.Leg3Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1393398016983 : ℚ) / 576460752303423488, (1578429949887 : ℚ) / 576460752303423488⟩, ⟨(-392154688381 : ℚ) / 1152921504606846976, (-326676238963 : ℚ) / 1152921504606846976⟩, ⟨(2783008458097 : ℚ) / 1152921504606846976, (3063515758869 : ℚ) / 1152921504606846976⟩], ![⟨(-53166268731775 : ℚ) / 1152921504606846976, (-43456757864119 : ℚ) / 1152921504606846976⟩, ⟨(-74398501344521 : ℚ) / 144115188075855872, (-141938802046265 : ℚ) / 288230376151711744⟩, ⟨(-139304118651363 : ℚ) / 288230376151711744, (-531065527653127 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg3Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
