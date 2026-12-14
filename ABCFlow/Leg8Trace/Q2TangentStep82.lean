/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState83
import ABCFlow.Leg8Data.Q2TangentState82
import ABCFlow.Leg8Trace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(53727734100691 : ℚ) / 576460752303423488, (15276099127867 : ℚ) / 144115188075855872⟩, ⟨(-319880218838737 : ℚ) / 1152921504606846976, (-289034446219853 : ℚ) / 1152921504606846976⟩, ⟨(-361120231435589 : ℚ) / 1152921504606846976, (-319170055609195 : ℚ) / 1152921504606846976⟩], ![⟨(149188113770673 : ℚ) / 576460752303423488, (362046428278885 : ℚ) / 1152921504606846976⟩, ⟨(-1220303036123715 : ℚ) / 1152921504606846976, (-563270790413941 : ℚ) / 576460752303423488⟩, ⟨(-1045266628876913 : ℚ) / 1152921504606846976, (-885062469510861 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg8Trace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
