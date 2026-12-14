/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-577314406253 : ℚ) / 1152921504606846976, (36082150329 : ℚ) / 72057594037927936⟩, ⟨(-39901186987 : ℚ) / 576460752303423488, (9975296745 : ℚ) / 144115188075855872⟩, ⟨(-54063827027 : ℚ) / 1152921504606846976, (54063827037 : ℚ) / 1152921504606846976⟩], ![⟨(-5324425391337 : ℚ) / 1152921504606846976, (5324425394905 : ℚ) / 1152921504606846976⟩, ⟨(-163986837673 : ℚ) / 288230376151711744, (81993418837 : ℚ) / 144115188075855872⟩, ⟨(-106616201825 : ℚ) / 288230376151711744, (3331756307 : ℚ) / 9007199254740992⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state99, box99⟩

end ABCFlow.Leg3Tangent.Q0
