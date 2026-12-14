/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-4473477193125 : ℚ) / 1152921504606846976, (4473477192705 : ℚ) / 1152921504606846976⟩, ⟨(-1381693001739 : ℚ) / 1152921504606846976, (1381693001755 : ℚ) / 1152921504606846976⟩, ⟨(-128469542193 : ℚ) / 288230376151711744, (513878168777 : ℚ) / 1152921504606846976⟩], ![⟨(-28679927144173 : ℚ) / 1152921504606846976, (14339963572659 : ℚ) / 576460752303423488⟩, ⟨(-8693257182767 : ℚ) / 1152921504606846976, (8693257182837 : ℚ) / 1152921504606846976⟩, ⟨(-796127563137 : ℚ) / 288230376151711744, (3184510252595 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state123, box123⟩

end ABCFlow.Leg7Tangent.Q3
