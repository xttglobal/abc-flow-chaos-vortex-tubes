/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState67
import ABCFlow.Leg4Data.Q0TangentState66
import ABCFlow.Leg4Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(140345354596959 : ℚ) / 288230376151711744, (153826188595459 : ℚ) / 288230376151711744⟩, ⟨(-295276397749723 : ℚ) / 576460752303423488, (-541685634290989 : ℚ) / 1152921504606846976⟩, ⟨(400300944624125 : ℚ) / 1152921504606846976, (456798866543823 : ℚ) / 1152921504606846976⟩], ![⟨(736511242713287 : ℚ) / 288230376151711744, (3269716151657481 : ℚ) / 1152921504606846976⟩, ⟨(-874174267609377 : ℚ) / 288230376151711744, (-3187550197371401 : ℚ) / 1152921504606846976⟩, ⟨(2458218150730981 : ℚ) / 1152921504606846976, (687971417274265 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg4Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
