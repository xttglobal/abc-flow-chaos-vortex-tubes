/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-152797550667 : ℚ) / 576460752303423488, (305595101071 : ℚ) / 1152921504606846976⟩, ⟨(-375909427673 : ℚ) / 1152921504606846976, (187954713829 : ℚ) / 576460752303423488⟩, ⟨(-309478811127 : ℚ) / 1152921504606846976, (77369702789 : ℚ) / 288230376151711744⟩], ![⟨(-2533342785287 : ℚ) / 1152921504606846976, (2533342786251 : ℚ) / 1152921504606846976⟩, ⟨(-2813670504961 : ℚ) / 1152921504606846976, (2813670504961 : ℚ) / 1152921504606846976⟩, ⟨(-560505126049 : ℚ) / 288230376151711744, (560505126045 : ℚ) / 288230376151711744⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state112, box112⟩

end ABCFlow.Leg3Tangent.Q0
