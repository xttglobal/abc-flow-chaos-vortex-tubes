/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-119636763157 : ℚ) / 288230376151711744, (239273525437 : ℚ) / 576460752303423488⟩, ⟨(-88752800789 : ℚ) / 1152921504606846976, (88752800793 : ℚ) / 1152921504606846976⟩, ⟨(-6562615173 : ℚ) / 144115188075855872, (52500921379 : ℚ) / 1152921504606846976⟩], ![⟨(-901194913619 : ℚ) / 288230376151711744, (3604779653839 : ℚ) / 1152921504606846976⟩, ⟨(-320182621705 : ℚ) / 576460752303423488, (640365243421 : ℚ) / 1152921504606846976⟩, ⟨(-377744520775 : ℚ) / 1152921504606846976, (377744520767 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state90, box90⟩

end ABCFlow.Leg8Tangent.Q2
