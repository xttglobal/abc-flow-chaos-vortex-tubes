/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState55
import ABCFlow.Leg2Data.Q3TangentState54
import ABCFlow.Leg2Trace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(39044679776725 : ℚ) / 144115188075855872, (90202882743561 : ℚ) / 288230376151711744⟩, ⟨(-37596844502085 : ℚ) / 144115188075855872, (-15970433157579 : ℚ) / 72057594037927936⟩, ⟨(235306869813761 : ℚ) / 1152921504606846976, (136940446751443 : ℚ) / 576460752303423488⟩], ![⟨(457070045598147 : ℚ) / 288230376151711744, (2123225417207823 : ℚ) / 1152921504606846976⟩, ⟨(-2219773824065561 : ℚ) / 1152921504606846976, (-1952972689983677 : ℚ) / 1152921504606846976⟩, ⟨(1189031952456439 : ℚ) / 1152921504606846976, (183458220126809 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg2Trace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
