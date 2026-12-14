/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState55
import ABCFlow.Leg2Data.Q2TangentState54
import ABCFlow.Leg2Trace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(156238643393063 : ℚ) / 576460752303423488, (360929450414029 : ℚ) / 1152921504606846976⟩, ⟨(-75230002536777 : ℚ) / 288230376151711744, (-127832947466731 : ℚ) / 576460752303423488⟩, ⟨(235413666898793 : ℚ) / 1152921504606846976, (273987215666295 : ℚ) / 1152921504606846976⟩], ![⟨(228048516314911 : ℚ) / 144115188075855872, (1059304874702137 : ℚ) / 576460752303423488⟩, ⟨(-2215840589011693 : ℚ) / 1152921504606846976, (-1949643173793991 : ℚ) / 1152921504606846976⟩, ⟨(1186724594848391 : ℚ) / 1152921504606846976, (1464776994354151 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg2Trace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
