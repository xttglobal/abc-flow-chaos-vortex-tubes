/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState55
import ABCFlow.Leg3Data.Q3TangentState54
import ABCFlow.Leg3Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(145703233437333 : ℚ) / 576460752303423488, (336838489692591 : ℚ) / 1152921504606846976⟩, ⟨(-280604101609347 : ℚ) / 1152921504606846976, (-238240104261255 : ℚ) / 1152921504606846976⟩, ⟨(109877160701407 : ℚ) / 576460752303423488, (127988869345705 : ℚ) / 576460752303423488⟩], ![⟨(898978140389873 : ℚ) / 576460752303423488, (1044791174182413 : ℚ) / 576460752303423488⟩, ⟨(-547116221294257 : ℚ) / 288230376151711744, (-962664043690139 : ℚ) / 576460752303423488⟩, ⟨(145629193937641 : ℚ) / 144115188075855872, (360238671764611 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg3Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
