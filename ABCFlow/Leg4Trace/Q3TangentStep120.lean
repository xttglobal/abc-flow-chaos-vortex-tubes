/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState121
import ABCFlow.Leg4Data.Q3TangentState120
import ABCFlow.Leg4Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(90416705690383 : ℚ) / 576460752303423488, (108017511637113 : ℚ) / 576460752303423488⟩, ⟨(-5550193161407 : ℚ) / 1152921504606846976, (2583544623465 : ℚ) / 72057594037927936⟩, ⟨(-20654624681007 : ℚ) / 72057594037927936, (-38173153344253 : ℚ) / 144115188075855872⟩], ![⟨(189085519658855 : ℚ) / 288230376151711744, (911952080470489 : ℚ) / 1152921504606846976⟩, ⟨(74724648323173 : ℚ) / 1152921504606846976, (271470687002359 : ℚ) / 1152921504606846976⟩, ⟨(-1303619622130955 : ℚ) / 1152921504606846976, (-1168922383257147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg4Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
