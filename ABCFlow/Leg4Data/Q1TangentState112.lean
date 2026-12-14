/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-366842548169 : ℚ) / 1152921504606846976, (366842550019 : ℚ) / 1152921504606846976⟩, ⟨(-47129905847 : ℚ) / 144115188075855872, (377039246783 : ℚ) / 1152921504606846976⟩, ⟨(-337915259309 : ℚ) / 1152921504606846976, (337915259317 : ℚ) / 1152921504606846976⟩], ![⟨(-715975314387 : ℚ) / 288230376151711744, (2863901255211 : ℚ) / 1152921504606846976⟩, ⟨(-1294288520889 : ℚ) / 576460752303423488, (2588577041769 : ℚ) / 1152921504606846976⟩, ⟨(-2220279082881 : ℚ) / 1152921504606846976, (2220279082883 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state112, box112⟩

end ABCFlow.Leg4Tangent.Q1
