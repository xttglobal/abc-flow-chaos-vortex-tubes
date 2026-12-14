/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState44
import ABCFlow.Leg6Data.Q2TangentState43
import ABCFlow.Leg6Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(12579704259047 : ℚ) / 1152921504606846976, (13787866767995 : ℚ) / 1152921504606846976⟩, ⟨(-23313838234523 : ℚ) / 1152921504606846976, (-22787957076897 : ℚ) / 1152921504606846976⟩, ⟨(8715149626937 : ℚ) / 1152921504606846976, (5248719107269 : ℚ) / 576460752303423488⟩], ![⟨(170484640785555 : ℚ) / 1152921504606846976, (44920945796657 : ℚ) / 288230376151711744⟩, ⟨(125229471840325 : ℚ) / 1152921504606846976, (22864104099505 : ℚ) / 144115188075855872⟩, ⟨(550219111364039 : ℚ) / 1152921504606846976, (586577178158119 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg6Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
