/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState121
import ABCFlow.Leg3Data.Q2TangentState120
import ABCFlow.Leg3Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(97405437784571 : ℚ) / 576460752303423488, (57914962497407 : ℚ) / 288230376151711744⟩, ⟨(49757752675701 : ℚ) / 1152921504606846976, (47317371101905 : ℚ) / 576460752303423488⟩, ⟨(-158119885272397 : ℚ) / 576460752303423488, (-284607027354067 : ℚ) / 1152921504606846976⟩], ![⟨(121209765255357 : ℚ) / 144115188075855872, (1161440686717279 : ℚ) / 1152921504606846976⟩, ⟨(352150058690807 : ℚ) / 1152921504606846976, (72206388623795 : ℚ) / 144115188075855872⟩, ⟨(-189564320118007 : ℚ) / 144115188075855872, (-1329577956436455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg3Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
