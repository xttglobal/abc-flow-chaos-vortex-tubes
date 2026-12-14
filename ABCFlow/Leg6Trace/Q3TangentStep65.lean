/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState66
import ABCFlow.Leg6Data.Q3TangentState65
import ABCFlow.Leg6Trace.Q3Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(-129968600083981 : ℚ) / 1152921504606846976, (-123880857881049 : ℚ) / 1152921504606846976⟩, ⟨(-39760240773409 : ℚ) / 288230376151711744, (-153934766934763 : ℚ) / 1152921504606846976⟩, ⟨(57675694548995 : ℚ) / 576460752303423488, (14745822093591 : ℚ) / 144115188075855872⟩], ![⟨(-574263667286593 : ℚ) / 576460752303423488, (-1086052290532449 : ℚ) / 1152921504606846976⟩, ⟨(-1608812671218783 : ℚ) / 1152921504606846976, (-1546846567013147 : ℚ) / 1152921504606846976⟩, ⟨(566845793173589 : ℚ) / 576460752303423488, (589014291396389 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg6Trace.Q3.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
