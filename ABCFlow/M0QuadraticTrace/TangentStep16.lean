/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep15
import ABCFlow.M0QuadraticTrace.Step16

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-1457369 : ℚ) / 288230376151711744, (1457369 : ℚ) / 288230376151711744⟩, ⟨(-4406787 : ℚ) / 1152921504606846976, (4406785 : ℚ) / 1152921504606846976⟩, ⟨(-5253 : ℚ) / 4503599627370496, (5253 : ℚ) / 4503599627370496⟩], ![⟨(-796680769 : ℚ) / 576460752303423488, (199170191 : ℚ) / 144115188075855872⟩, ⟨(-602074873 : ℚ) / 576460752303423488, (75259359 : ℚ) / 72057594037927936⟩, ⟨(-181163997 : ℚ) / 576460752303423488, (45290999 : ℚ) / 144115188075855872⟩]]

def state17 : QuadraticTangentState := ⟨M0QuadraticTrace.state17, box17⟩

def step16 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(-354904909171 : ℚ) / 288230376151711744, (-38036670693 : ℚ) / 36028797018963968⟩, ⟨(212417083689 : ℚ) / 576460752303423488, (511177952597 : ℚ) / 1152921504606846976⟩, ⟨(-52740252063 : ℚ) / 36028797018963968, (-1553780272883 : ℚ) / 1152921504606846976⟩], ![⟨(122392534851793 : ℚ) / 1152921504606846976, (138656034540961 : ℚ) / 1152921504606846976⟩, ⟨(401544866579687 : ℚ) / 1152921504606846976, (214629314958645 : ℚ) / 576460752303423488⟩, ⟨(192011016757977 : ℚ) / 576460752303423488, (51605671012983 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts M0QuadraticTrace.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
