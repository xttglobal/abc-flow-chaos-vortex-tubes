/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState67
import ABCFlow.Leg4Data.Q1TangentState66
import ABCFlow.Leg4Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(140586017566461 : ℚ) / 288230376151711744, (616263239139473 : ℚ) / 1152921504606846976⟩, ⟨(-73930528634171 : ℚ) / 144115188075855872, (-2119514305895 : ℚ) / 4503599627370496⟩, ⟨(100288220711041 : ℚ) / 288230376151711744, (457641585523261 : ℚ) / 1152921504606846976⟩], ![⟨(1480463710113181 : ℚ) / 576460752303423488, (3285519494860693 : ℚ) / 1152921504606846976⟩, ⟨(-878018629065505 : ℚ) / 288230376151711744, (-1601088695930129 : ℚ) / 576460752303423488⟩, ⟨(2469681542594005 : ℚ) / 1152921504606846976, (2764225027414871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg4Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
