/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg7Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-5009 : ℚ) / 1152921504606846976, (5009 : ℚ) / 1152921504606846976⟩, ⟨(-2687 : ℚ) / 576460752303423488, (2687 : ℚ) / 576460752303423488⟩, ⟨(-309 : ℚ) / 72057594037927936, (309 : ℚ) / 72057594037927936⟩], ![⟨(-1067267 : ℚ) / 1152921504606846976, (266817 : ℚ) / 288230376151711744⟩, ⟨(-286221 : ℚ) / 288230376151711744, (286221 : ℚ) / 288230376151711744⟩, ⟨(-526635 : ℚ) / 576460752303423488, (1053269 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-215836898285 : ℚ) / 288230376151711744, (-104247181695 : ℚ) / 144115188075855872⟩, ⟨(-1852690819923 : ℚ) / 1152921504606846976, (-436320698519 : ℚ) / 288230376151711744⟩, ⟨(-2367493297 : ℚ) / 1152921504606846976, (59359929651 : ℚ) / 288230376151711744⟩], ![⟨(-187525110838971 : ℚ) / 576460752303423488, (-372216827086151 : ℚ) / 1152921504606846976⟩, ⟨(136951988272447 : ℚ) / 1152921504606846976, (183392889022733 : ℚ) / 1152921504606846976⟩, ⟨(-3502424799895 : ℚ) / 288230376151711744, (84428254417 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg7Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
