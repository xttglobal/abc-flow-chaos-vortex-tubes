/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-303292752117 : ℚ) / 1152921504606846976, (75823187919 : ℚ) / 288230376151711744⟩, ⟨(-213933115007 : ℚ) / 1152921504606846976, (6685409843 : ℚ) / 36028797018963968⟩, ⟨(-138176669599 : ℚ) / 1152921504606846976, (138176669613 : ℚ) / 1152921504606846976⟩], ![⟨(-2697882836817 : ℚ) / 1152921504606846976, (2697882838415 : ℚ) / 1152921504606846976⟩, ⟨(-205769728821 : ℚ) / 144115188075855872, (1646157830573 : ℚ) / 1152921504606846976⟩, ⟨(-251008636593 : ℚ) / 288230376151711744, (1004034546365 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state107, box107⟩

end ABCFlow.Leg3Tangent.Q0
