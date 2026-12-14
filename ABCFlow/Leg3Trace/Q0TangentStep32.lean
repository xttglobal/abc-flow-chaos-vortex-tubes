/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState33
import ABCFlow.Leg3Data.Q0TangentState32
import ABCFlow.Leg3Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5119465592171 : ℚ) / 576460752303423488, (2944990954987 : ℚ) / 288230376151711744⟩, ⟨(-4509582366905 : ℚ) / 1152921504606846976, (-903362702989 : ℚ) / 288230376151711744⟩, ⟨(7792358276739 : ℚ) / 1152921504606846976, (8767692505213 : ℚ) / 1152921504606846976⟩], ![⟨(30537934302711 : ℚ) / 1152921504606846976, (20796530210019 : ℚ) / 576460752303423488⟩, ⟨(-781297468862107 : ℚ) / 1152921504606846976, (-769348882748783 : ℚ) / 1152921504606846976⟩, ⟨(-691196089930511 : ℚ) / 1152921504606846976, (-172073864804429 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg3Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
