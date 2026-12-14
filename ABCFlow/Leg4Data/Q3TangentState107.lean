/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-476325095853 : ℚ) / 1152921504606846976, (476325092421 : ℚ) / 1152921504606846976⟩, ⟨(-270422496457 : ℚ) / 1152921504606846976, (270422496465 : ℚ) / 1152921504606846976⟩, ⟨(-133988335031 : ℚ) / 1152921504606846976, (133988335031 : ℚ) / 1152921504606846976⟩], ![⟨(-3924033758127 : ℚ) / 1152921504606846976, (3924033760329 : ℚ) / 1152921504606846976⟩, ⟨(-475872742755 : ℚ) / 288230376151711744, (1903490971029 : ℚ) / 1152921504606846976⟩, ⟨(-889839293127 : ℚ) / 1152921504606846976, (444919646563 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state107, box107⟩

end ABCFlow.Leg4Tangent.Q3
