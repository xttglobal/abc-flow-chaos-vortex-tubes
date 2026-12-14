/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState87
import ABCFlow.Leg3Data.Q3TangentState86
import ABCFlow.Leg3Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(26653358277493 : ℚ) / 1152921504606846976, (11536267829031 : ℚ) / 288230376151711744⟩, ⟨(-52724790175987 : ℚ) / 144115188075855872, (-185195469660575 : ℚ) / 576460752303423488⟩, ⟨(-14608086643975 : ℚ) / 36028797018963968, (-208127790254129 : ℚ) / 576460752303423488⟩], ![⟨(15739323537117 : ℚ) / 576460752303423488, (56230883761825 : ℚ) / 576460752303423488⟩, ⟨(-1806409648787909 : ℚ) / 1152921504606846976, (-399484518202063 : ℚ) / 288230376151711744⟩, ⟨(-881315589797649 : ℚ) / 576460752303423488, (-1537897683390889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg3Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
