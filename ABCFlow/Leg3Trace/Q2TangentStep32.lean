/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState33
import ABCFlow.Leg3Data.Q2TangentState32
import ABCFlow.Leg3Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5116078926531 : ℚ) / 576460752303423488, (11771795396821 : ℚ) / 1152921504606846976⟩, ⟨(-17590407479 : ℚ) / 4503599627370496, (-112758453901 : ℚ) / 36028797018963968⟩, ⟨(7787804686035 : ℚ) / 1152921504606846976, (4381087074679 : ℚ) / 576460752303423488⟩], ![⟨(30828684635827 : ℚ) / 1152921504606846976, (20961663971841 : ℚ) / 576460752303423488⟩, ⟨(-782384066255993 : ℚ) / 1152921504606846976, (-385175107665857 : ℚ) / 576460752303423488⟩, ⟨(-86496182038461 : ℚ) / 144115188075855872, (-689022600812909 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg3Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
