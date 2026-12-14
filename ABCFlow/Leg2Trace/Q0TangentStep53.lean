/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState54
import ABCFlow.Leg2Data.Q0TangentState53
import ABCFlow.Leg2Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(33698736045453 : ℚ) / 144115188075855872, (19564579980859 : ℚ) / 72057594037927936⟩, ⟨(-256199937102635 : ℚ) / 1152921504606846976, (-216341066738629 : ℚ) / 1152921504606846976⟩, ⟨(100741066828515 : ℚ) / 576460752303423488, (235910010061759 : ℚ) / 1152921504606846976⟩], ![⟨(1560288901173789 : ℚ) / 1152921504606846976, (911164022370629 : ℚ) / 576460752303423488⟩, ⟨(-1947824430185411 : ℚ) / 1152921504606846976, (-1717824348510443 : ℚ) / 1152921504606846976⟩, ⟨(936213564491057 : ℚ) / 1152921504606846976, (296480746498969 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg2Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
