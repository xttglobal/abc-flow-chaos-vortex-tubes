/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-37980256025 : ℚ) / 1152921504606846976, (9495064125 : ℚ) / 288230376151711744⟩, ⟨(-29893440327 : ℚ) / 1152921504606846976, (3736680041 : ℚ) / 144115188075855872⟩, ⟨(-16657562785 : ℚ) / 576460752303423488, (33315125571 : ℚ) / 1152921504606846976⟩], ![⟨(-380277173673 : ℚ) / 1152921504606846976, (190138587081 : ℚ) / 576460752303423488⟩, ⟨(-134527083387 : ℚ) / 576460752303423488, (269054166775 : ℚ) / 1152921504606846976⟩, ⟨(-149116365441 : ℚ) / 576460752303423488, (149116365441 : ℚ) / 576460752303423488⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state76, box76⟩

end ABCFlow.Leg3Tangent.Q1
