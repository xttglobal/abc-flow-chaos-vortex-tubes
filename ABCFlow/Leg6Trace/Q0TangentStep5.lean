/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState6
import ABCFlow.Leg6Data.Q0TangentState5
import ABCFlow.Leg6Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-13276627881923 : ℚ) / 1152921504606846976, (-1616850374095 : ℚ) / 144115188075855872⟩, ⟨(-7878635643569 : ℚ) / 1152921504606846976, (-1657454383349 : ℚ) / 288230376151711744⟩, ⟨(1209245965745 : ℚ) / 1152921504606846976, (689685927175 : ℚ) / 576460752303423488⟩], ![⟨(-17518419736915 : ℚ) / 1152921504606846976, (-6355360639873 : ℚ) / 576460752303423488⟩, ⟨(108843585882055 : ℚ) / 1152921504606846976, (112222862076653 : ℚ) / 1152921504606846976⟩, ⟨(66694159989435 : ℚ) / 1152921504606846976, (40660949070299 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg6Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
