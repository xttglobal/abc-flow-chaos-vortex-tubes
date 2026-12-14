/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-1036145 : ℚ) / 1152921504606846976, (518073 : ℚ) / 576460752303423488⟩, ⟨(-209873 : ℚ) / 288230376151711744, (839491 : ℚ) / 1152921504606846976⟩, ⟨(-165579 : ℚ) / 1152921504606846976, (165581 : ℚ) / 1152921504606846976⟩], ![⟨(-55525831 : ℚ) / 288230376151711744, (111051663 : ℚ) / 576460752303423488⟩, ⟨(-180142043 : ℚ) / 1152921504606846976, (180142047 : ℚ) / 1152921504606846976⟩, ⟨(-33226667 : ℚ) / 1152921504606846976, (16613333 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state22, box22⟩

end ABCFlow.Leg8Tangent.Q1
