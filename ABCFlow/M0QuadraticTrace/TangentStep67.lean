/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState68
import ABCFlow.M0QuadraticData.TangentState67
import ABCFlow.M0QuadraticTrace.Step67

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step67 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(-533864505816441 : ℚ) / 1152921504606846976, (-502977285408091 : ℚ) / 1152921504606846976⟩, ⟨(343062650897837 : ℚ) / 1152921504606846976, (93791832140041 : ℚ) / 288230376151711744⟩, ⟨(-260951141807227 : ℚ) / 576460752303423488, (-493033392298129 : ℚ) / 1152921504606846976⟩], ![⟨(1360149333392797 : ℚ) / 576460752303423488, (2898412620713351 : ℚ) / 1152921504606846976⟩, ⟨(-2401977573137817 : ℚ) / 1152921504606846976, (-1120626345469437 : ℚ) / 576460752303423488⟩, ⟨(376034253963717 : ℚ) / 144115188075855872, (1590442425772341 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts M0QuadraticTrace.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
