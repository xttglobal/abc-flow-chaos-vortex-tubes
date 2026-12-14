/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState65
import ABCFlow.Leg4Data.Q2TangentState64
import ABCFlow.Leg4Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(163540734787603 : ℚ) / 288230376151711744, (341479719176491 : ℚ) / 576460752303423488⟩, ⟨(-80630500535621 : ℚ) / 144115188075855872, (-623410109882657 : ℚ) / 1152921504606846976⟩, ⟨(498377198553103 : ℚ) / 1152921504606846976, (529647927519779 : ℚ) / 1152921504606846976⟩], ![⟨(3511531652198377 : ℚ) / 1152921504606846976, (3696199189377465 : ℚ) / 1152921504606846976⟩, ⟨(-3871656102500349 : ℚ) / 1152921504606846976, (-116161825835211 : ℚ) / 36028797018963968⟩, ⟨(2961893264536027 : ℚ) / 1152921504606846976, (388764030073887 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg4Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
