/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState145
import ABCFlow.Leg6Data.Q3TangentState144
import ABCFlow.Leg6Trace.Q3Step144

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step144 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step144
  inputBox := box144
  outputBox := box145
  tubeBox := ![![⟨(-4935910269949 : ℚ) / 36028797018963968, (-131705114314577 : ℚ) / 1152921504606846976⟩, ⟨(498377376215763 : ℚ) / 1152921504606846976, (563573039205085 : ℚ) / 1152921504606846976⟩, ⟨(579825218801321 : ℚ) / 1152921504606846976, (654172644744891 : ℚ) / 1152921504606846976⟩], ![⟨(39012289770447 : ℚ) / 288230376151711744, (120558804004129 : ℚ) / 576460752303423488⟩, ⟨(-50370541158771 : ℚ) / 36028797018963968, (-362157817675121 : ℚ) / 288230376151711744⟩, ⟨(-668481001181435 : ℚ) / 576460752303423488, (-1114282125755377 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step144_accepted : step144.check = true := by
  apply step144.check_of_parts ABCFlow.Leg6Trace.Q3.step144_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
