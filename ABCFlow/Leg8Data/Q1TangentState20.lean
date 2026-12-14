/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-185001 : ℚ) / 288230376151711744, (740005 : ℚ) / 1152921504606846976⟩, ⟨(-299753 : ℚ) / 576460752303423488, (299753 : ℚ) / 576460752303423488⟩, ⟨(-65549 : ℚ) / 576460752303423488, (131101 : ℚ) / 1152921504606846976⟩], ![⟨(-20077113 : ℚ) / 144115188075855872, (20077113 : ℚ) / 144115188075855872⟩, ⟨(-130216031 : ℚ) / 1152921504606846976, (65108017 : ℚ) / 576460752303423488⟩, ⟨(-6836381 : ℚ) / 288230376151711744, (13672761 : ℚ) / 576460752303423488⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state20, box20⟩

end ABCFlow.Leg8Tangent.Q1
