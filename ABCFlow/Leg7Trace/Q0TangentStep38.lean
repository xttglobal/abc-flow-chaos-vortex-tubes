/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState39
import ABCFlow.Leg7Data.Q0TangentState38
import ABCFlow.Leg7Trace.Q0Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(27051767488291 : ℚ) / 1152921504606846976, (15697551455313 : ℚ) / 576460752303423488⟩, ⟨(-2056432258311 : ℚ) / 144115188075855872, (-6763247075597 : ℚ) / 576460752303423488⟩, ⟨(18622502001483 : ℚ) / 1152921504606846976, (5360787315505 : ℚ) / 288230376151711744⟩], ![⟨(14488448615169 : ℚ) / 144115188075855872, (34897111409421 : ℚ) / 288230376151711744⟩, ⟨(-440086029059485 : ℚ) / 576460752303423488, (-875849274251369 : ℚ) / 1152921504606846976⟩, ⟨(-349196817825505 : ℚ) / 576460752303423488, (-167205815616165 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg7Trace.Q0.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
