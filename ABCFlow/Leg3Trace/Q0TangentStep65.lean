/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState66
import ABCFlow.Leg3Data.Q0TangentState65
import ABCFlow.Leg3Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(31036508494557 : ℚ) / 72057594037927936, (136079646171635 : ℚ) / 288230376151711744⟩, ⟨(-129940976742117 : ℚ) / 288230376151711744, (-476634073501823 : ℚ) / 1152921504606846976⟩, ⟨(171137446400847 : ℚ) / 576460752303423488, (196223171751437 : ℚ) / 576460752303423488⟩], ![⟨(2979976897786463 : ℚ) / 1152921504606846976, (3308025553246939 : ℚ) / 1152921504606846976⟩, ⟨(-3545809797912833 : ℚ) / 1152921504606846976, (-1616679655639329 : ℚ) / 576460752303423488⟩, ⟨(1216779307166683 : ℚ) / 576460752303423488, (1364787676108817 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg3Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
