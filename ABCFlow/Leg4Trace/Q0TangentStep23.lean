/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState24
import ABCFlow.Leg4Data.Q0TangentState23
import ABCFlow.Leg4Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1484885271729 : ℚ) / 576460752303423488, (1682948823579 : ℚ) / 576460752303423488⟩, ⟨(-471047851201 : ℚ) / 1152921504606846976, (-93875444371 : ℚ) / 288230376151711744⟩, ⟨(1437939917709 : ℚ) / 576460752303423488, (3169748592575 : ℚ) / 1152921504606846976⟩], ![⟨(-23426338545445 : ℚ) / 576460752303423488, (-19102953685309 : ℚ) / 576460752303423488⟩, ⟨(-310347563801863 : ℚ) / 576460752303423488, (-296924146364619 : ℚ) / 576460752303423488⟩, ⟨(-584150187417887 : ℚ) / 1152921504606846976, (-558544644023157 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg4Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
