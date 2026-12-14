/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState101
import ABCFlow.Leg3Data.Q0TangentState100
import ABCFlow.Leg3Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-202069764221469 : ℚ) / 1152921504606846976, (-22589775940669 : ℚ) / 144115188075855872⟩, ⟨(-950927277603229 : ℚ) / 1152921504606846976, (-867572398034655 : ℚ) / 1152921504606846976⟩, ⟨(-1007857640398487 : ℚ) / 1152921504606846976, (-28943569587691 : ℚ) / 36028797018963968⟩], ![⟨(-732279715689349 : ℚ) / 1152921504606846976, (-630800678175521 : ℚ) / 1152921504606846976⟩, ⟨(-1925815302985739 : ℚ) / 576460752303423488, (-1748653475217069 : ℚ) / 576460752303423488⟩, ⟨(-495700521690779 : ℚ) / 144115188075855872, (-3622507015151239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg3Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
