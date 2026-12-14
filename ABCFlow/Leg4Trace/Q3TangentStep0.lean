/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg4Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-2017 : ℚ) / 576460752303423488, (4035 : ℚ) / 1152921504606846976⟩, ⟨(-2159 : ℚ) / 576460752303423488, (2159 : ℚ) / 576460752303423488⟩, ⟨(-3983 : ℚ) / 1152921504606846976, (3983 : ℚ) / 1152921504606846976⟩], ![⟨(-1073999 : ℚ) / 1152921504606846976, (1073999 : ℚ) / 1152921504606846976⟩, ⟨(-1149665 : ℚ) / 1152921504606846976, (35927 : ℚ) / 36028797018963968⟩, ⟨(-1060213 : ℚ) / 1152921504606846976, (1060213 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-341525904993 : ℚ) / 576460752303423488, (-328707192601 : ℚ) / 576460752303423488⟩, ⟨(-371262914943 : ℚ) / 288230376151711744, (-43763073877 : ℚ) / 36028797018963968⟩, ⟨(-1991919507 : ℚ) / 1152921504606846976, (191747971901 : ℚ) / 1152921504606846976⟩], ![⟨(-188150771888031 : ℚ) / 576460752303423488, (-186636064523113 : ℚ) / 576460752303423488⟩, ⟨(67401230506597 : ℚ) / 576460752303423488, (90628072779563 : ℚ) / 576460752303423488⟩, ⟨(-49886079123 : ℚ) / 4503599627370496, (90846963819 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg4Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
