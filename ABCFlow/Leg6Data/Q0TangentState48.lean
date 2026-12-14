/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-331008107 : ℚ) / 1152921504606846976, (165504047 : ℚ) / 576460752303423488⟩, ⟨(-12715747 : ℚ) / 288230376151711744, (50862989 : ℚ) / 1152921504606846976⟩, ⟨(-142245067 : ℚ) / 1152921504606846976, (2222579 : ℚ) / 18014398509481984⟩], ![⟨(-311670757 : ℚ) / 36028797018963968, (4986732105 : ℚ) / 576460752303423488⟩, ⟨(-1539910181 : ℚ) / 1152921504606846976, (769955087 : ℚ) / 576460752303423488⟩, ⟨(-4418193637 : ℚ) / 1152921504606846976, (552274203 : ℚ) / 144115188075855872⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state48, box48⟩

end ABCFlow.Leg6Tangent.Q0
