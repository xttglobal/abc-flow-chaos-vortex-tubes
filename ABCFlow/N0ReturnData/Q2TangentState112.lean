/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-390545496299 : ℚ) / 1152921504606846976, (195272747609 : ℚ) / 576460752303423488⟩, ⟨(-122066661497 : ℚ) / 288230376151711744, (488266645995 : ℚ) / 1152921504606846976⟩, ⟨(-99662919745 : ℚ) / 288230376151711744, (1557233121 : ℚ) / 4503599627370496⟩], ![⟨(-2792781997851 : ℚ) / 1152921504606846976, (1396390999129 : ℚ) / 576460752303423488⟩, ⟨(-3169957368129 : ℚ) / 1152921504606846976, (792489342031 : ℚ) / 288230376151711744⟩, ⟨(-2508111124211 : ℚ) / 1152921504606846976, (2508111124205 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state112, box112⟩

end ABCFlow.N0ReturnTangent.Q2
