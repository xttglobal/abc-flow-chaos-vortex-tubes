/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState27
import ABCFlow.Leg3Data.Q3TangentState26
import ABCFlow.Leg3Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4601961186291 : ℚ) / 1152921504606846976, (20448639725 : ℚ) / 4503599627370496⟩, ⟨(-1073218860395 : ℚ) / 1152921504606846976, (-824675126689 : ℚ) / 1152921504606846976⟩, ⟨(4107543527131 : ℚ) / 1152921504606846976, (4543878028393 : ℚ) / 1152921504606846976⟩], ![⟨(-19675914449949 : ℚ) / 1152921504606846976, (-5924699644953 : ℚ) / 576460752303423488⟩, ⟨(-693082077177613 : ℚ) / 1152921504606846976, (-669002831428991 : ℚ) / 1152921504606846976⟩, ⟨(-644640976290907 : ℚ) / 1152921504606846976, (-623413494442909 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg3Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
