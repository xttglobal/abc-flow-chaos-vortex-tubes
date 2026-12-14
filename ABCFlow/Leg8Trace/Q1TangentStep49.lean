/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState50
import ABCFlow.Leg8Data.Q1TangentState49
import ABCFlow.Leg8Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(82037395897791 : ℚ) / 576460752303423488, (48079631342057 : ℚ) / 288230376151711744⟩, ⟨(-144600806630471 : ℚ) / 1152921504606846976, (-60294088822371 : ℚ) / 576460752303423488⟩, ⟨(14741512075639 : ℚ) / 144115188075855872, (69804855899291 : ℚ) / 576460752303423488⟩], ![⟨(817416579704347 : ℚ) / 1152921504606846976, (482955599649163 : ℚ) / 576460752303423488⟩, ⟨(-1239797205156461 : ℚ) / 1152921504606846976, (-565716025546787 : ℚ) / 576460752303423488⟩, ⟨(95928101582599 : ℚ) / 576460752303423488, (342471963479231 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg8Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
