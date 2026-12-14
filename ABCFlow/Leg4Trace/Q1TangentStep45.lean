/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState46
import ABCFlow.Leg4Data.Q1TangentState45
import ABCFlow.Leg4Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(33668066430563 : ℚ) / 576460752303423488, (78919487096509 : ℚ) / 1152921504606846976⟩, ⟨(-53834713494411 : ℚ) / 1152921504606846976, (-2794435814039 : ℚ) / 72057594037927936⟩, ⟨(46996590536191 : ℚ) / 1152921504606846976, (55544100641497 : ℚ) / 1152921504606846976⟩], ![⟨(338366590314225 : ℚ) / 1152921504606846976, (402007109188177 : ℚ) / 1152921504606846976⟩, ⟨(-850035975232469 : ℚ) / 1152921504606846976, (-25695566149383 : ℚ) / 36028797018963968⟩, ⟨(-293599613866339 : ℚ) / 1152921504606846976, (-216569240862367 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg4Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
