/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-435080385035 : ℚ) / 1152921504606846976, (435080384327 : ℚ) / 1152921504606846976⟩, ⟨(-40786678825 : ℚ) / 288230376151711744, (40786678819 : ℚ) / 288230376151711744⟩, ⟨(-68948847983 : ℚ) / 1152921504606846976, (8618605999 : ℚ) / 144115188075855872⟩], ![⟨(-1978047701183 : ℚ) / 576460752303423488, (3956095404927 : ℚ) / 1152921504606846976⟩, ⟨(-639015491945 : ℚ) / 576460752303423488, (1278030983895 : ℚ) / 1152921504606846976⟩, ⟨(-509206750993 : ℚ) / 1152921504606846976, (509206750989 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state103, box103⟩

end ABCFlow.Leg3Tangent.Q0
