/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-20046235 : ℚ) / 1152921504606846976, (626441 : ℚ) / 36028797018963968⟩, ⟨(-4371433 : ℚ) / 576460752303423488, (8742825 : ℚ) / 1152921504606846976⟩, ⟨(-1645451 : ℚ) / 576460752303423488, (3290903 : ℚ) / 1152921504606846976⟩], ![⟨(-200391037 : ℚ) / 72057594037927936, (1603128303 : ℚ) / 576460752303423488⟩, ⟨(-1165801901 : ℚ) / 1152921504606846976, (1165801903 : ℚ) / 1152921504606846976⟩, ⟨(-145356619 : ℚ) / 576460752303423488, (290713237 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state36, box36⟩

end ABCFlow.Leg7Tangent.Q1
