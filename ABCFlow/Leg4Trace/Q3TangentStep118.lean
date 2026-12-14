/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState119
import ABCFlow.Leg4Data.Q3TangentState118
import ABCFlow.Leg4Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(131535185151941 : ℚ) / 1152921504606846976, (39571079421757 : ℚ) / 288230376151711744⟩, ⟨(-10494496171003 : ℚ) / 144115188075855872, (-10456607212169 : ℚ) / 288230376151711744⟩, ⟨(-37131411507871 : ℚ) / 144115188075855872, (-143654069342985 : ℚ) / 576460752303423488⟩], ![⟨(565321227488105 : ℚ) / 1152921504606846976, (681255697895343 : ℚ) / 1152921504606846976⟩, ⟨(-235834600626825 : ℚ) / 1152921504606846976, (-60302116713075 : ℚ) / 1152921504606846976⟩, ⟨(-1135158323266031 : ℚ) / 1152921504606846976, (-266609430489891 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg4Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
