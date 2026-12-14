/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State137
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box137 : Fin 2 → JetChecker.Box := ![![⟨(-447144717739 : ℚ) / 1152921504606846976, (447144719957 : ℚ) / 1152921504606846976⟩, ⟨(-146187037395 : ℚ) / 1152921504606846976, (73093518821 : ℚ) / 576460752303423488⟩, ⟨(-73968732169 : ℚ) / 576460752303423488, (36984366083 : ℚ) / 288230376151711744⟩], ![⟨(-2747979173047 : ℚ) / 576460752303423488, (5495958347429 : ℚ) / 1152921504606846976⟩, ⟨(-34724039629 : ℚ) / 36028797018963968, (1111169268265 : ℚ) / 1152921504606846976⟩, ⟨(-930581097977 : ℚ) / 1152921504606846976, (116322637247 : ℚ) / 144115188075855872⟩]]

def state137 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state137, box137⟩

end ABCFlow.Leg6Tangent.Q2
