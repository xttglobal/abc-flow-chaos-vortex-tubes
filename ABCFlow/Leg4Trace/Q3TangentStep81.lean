/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState82
import ABCFlow.Leg4Data.Q3TangentState81
import ABCFlow.Leg4Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(124286909754445 : ℚ) / 1152921504606846976, (135768990218423 : ℚ) / 1152921504606846976⟩, ⟨(-232268725867709 : ℚ) / 1152921504606846976, (-217558247976691 : ℚ) / 1152921504606846976⟩, ⟨(-59939693121427 : ℚ) / 288230376151711744, (-206820417485779 : ℚ) / 1152921504606846976⟩], ![⟨(409487830644957 : ℚ) / 1152921504606846976, (475659389202399 : ℚ) / 1152921504606846976⟩, ⟨(-976490512666813 : ℚ) / 1152921504606846976, (-942926170339405 : ℚ) / 1152921504606846976⟩, ⟨(-643813577441819 : ℚ) / 1152921504606846976, (-253261895963335 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg4Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
