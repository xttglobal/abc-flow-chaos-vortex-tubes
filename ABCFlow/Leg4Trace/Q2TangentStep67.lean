/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState68
import ABCFlow.Leg4Data.Q2TangentState67
import ABCFlow.Leg4Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(509171161436923 : ℚ) / 1152921504606846976, (567153874414003 : ℚ) / 1152921504606846976⟩, ⟨(-273665307463913 : ℚ) / 576460752303423488, (-246652147975517 : ℚ) / 576460752303423488⟩, ⟨(343834974424931 : ℚ) / 1152921504606846976, (405493896550079 : ℚ) / 1152921504606846976⟩], ![⟨(332423878580447 : ℚ) / 144115188075855872, (375846125248905 : ℚ) / 144115188075855872⟩, ⟨(-3247623709286507 : ℚ) / 1152921504606846976, (-726896027490213 : ℚ) / 288230376151711744⟩, ⟨(2181072794368915 : ℚ) / 1152921504606846976, (2507272550446533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg4Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
