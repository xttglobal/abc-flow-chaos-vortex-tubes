/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState33
import ABCFlow.Leg2Data.Q0TangentState32
import ABCFlow.Leg2Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(2749369746741 : ℚ) / 288230376151711744, (12652588212207 : ℚ) / 1152921504606846976⟩, ⟨(-2421448475525 : ℚ) / 576460752303423488, (-3880311111263 : ℚ) / 1152921504606846976⟩, ⟨(4184997437877 : ℚ) / 576460752303423488, (4708643211227 : ℚ) / 576460752303423488⟩], ![⟨(31562406996113 : ℚ) / 1152921504606846976, (42786150526703 : ℚ) / 1152921504606846976⟩, ⟨(-781883071857229 : ℚ) / 1152921504606846976, (-769838285359441 : ℚ) / 1152921504606846976⟩, ⟨(-172588635949845 : ℚ) / 288230376151711744, (-42971420439851 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg2Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
