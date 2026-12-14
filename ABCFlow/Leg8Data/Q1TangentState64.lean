/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-12046004501 : ℚ) / 1152921504606846976, (1505750585 : ℚ) / 144115188075855872⟩, ⟨(-5051811637 : ℚ) / 576460752303423488, (5051811637 : ℚ) / 576460752303423488⟩, ⟨(-9661780797 : ℚ) / 1152921504606846976, (4830890399 : ℚ) / 576460752303423488⟩], ![⟨(-107235120081 : ℚ) / 576460752303423488, (214470241381 : ℚ) / 1152921504606846976⟩, ⟨(-38900610633 : ℚ) / 576460752303423488, (19450305317 : ℚ) / 288230376151711744⟩, ⟨(-36971653005 : ℚ) / 576460752303423488, (73943306013 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state64, box64⟩

end ABCFlow.Leg8Tangent.Q1
