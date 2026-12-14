/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState38
import ABCFlow.Leg2Data.Q3TangentState37
import ABCFlow.Leg2Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(11251163859841 : ℚ) / 576460752303423488, (26117565335067 : ℚ) / 1152921504606846976⟩, ⟨(-6760204979181 : ℚ) / 576460752303423488, (-11083731615715 : ℚ) / 1152921504606846976⟩, ⟨(15699156708729 : ℚ) / 1152921504606846976, (18054344171583 : ℚ) / 1152921504606846976⟩], ![⟨(52251063220091 : ℚ) / 576460752303423488, (126525948926341 : ℚ) / 1152921504606846976⟩, ⟨(-803849459275631 : ℚ) / 1152921504606846976, (-100043436819931 : ℚ) / 144115188075855872⟩, ⟨(-633941812219877 : ℚ) / 1152921504606846976, (-151613220666457 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg2Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
