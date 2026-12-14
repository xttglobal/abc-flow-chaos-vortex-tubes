/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-11160744351 : ℚ) / 1152921504606846976, (5580372685 : ℚ) / 576460752303423488⟩, ⟨(-13966085393 : ℚ) / 1152921504606846976, (6983042697 : ℚ) / 576460752303423488⟩, ⟨(-797316185 : ℚ) / 72057594037927936, (12757058959 : ℚ) / 1152921504606846976⟩], ![⟨(-185032055425 : ℚ) / 1152921504606846976, (185032056471 : ℚ) / 1152921504606846976⟩, ⟨(-15918051161 : ℚ) / 144115188075855872, (127344409289 : ℚ) / 1152921504606846976⟩, ⟨(-115580901845 : ℚ) / 1152921504606846976, (28895225461 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state68, box68⟩

end ABCFlow.Leg3Tangent.Q1
