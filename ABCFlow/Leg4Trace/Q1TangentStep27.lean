/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState28
import ABCFlow.Leg4Data.Q1TangentState27
import ABCFlow.Leg4Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(4928301922393 : ℚ) / 1152921504606846976, (2808188109579 : ℚ) / 576460752303423488⟩, ⟨(-658415913337 : ℚ) / 576460752303423488, (-1018463101403 : ℚ) / 1152921504606846976⟩, ⟨(4271157350131 : ℚ) / 1152921504606846976, (4734982352653 : ℚ) / 1152921504606846976⟩], ![⟨(-16822815659701 : ℚ) / 1152921504606846976, (-9701296791309 : ℚ) / 1152921504606846976⟩, ⟨(-711160403925857 : ℚ) / 1152921504606846976, (-86124528056127 : ℚ) / 144115188075855872⟩, ⟨(-664774150740571 : ℚ) / 1152921504606846976, (-645318542461339 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg4Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
