/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState65
import ABCFlow.Leg3Data.Q1TangentState64
import ABCFlow.Leg3Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(541843104433413 : ℚ) / 1152921504606846976, (72677758033875 : ℚ) / 144115188075855872⟩, ⟨(-275603630321413 : ℚ) / 576460752303423488, (-258671359406397 : ℚ) / 576460752303423488⟩, ⟨(48782252349529 : ℚ) / 144115188075855872, (431833647990145 : ℚ) / 1152921504606846976⟩], ![⟨(1646261520107285 : ℚ) / 576460752303423488, (1784668349006177 : ℚ) / 576460752303423488⟩, ⟨(-1891528500544515 : ℚ) / 576460752303423488, (-3530720608309175 : ℚ) / 1152921504606846976⟩, ⟨(2716032319990119 : ℚ) / 1152921504606846976, (738671300746211 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg3Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
