/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1238961 : ℚ) / 1152921504606846976, (1238959 : ℚ) / 1152921504606846976⟩, ⟨(-999919 : ℚ) / 1152921504606846976, (124989 : ℚ) / 144115188075855872⟩, ⟨(-96021 : ℚ) / 576460752303423488, (192043 : ℚ) / 1152921504606846976⟩], ![⟨(-263877639 : ℚ) / 1152921504606846976, (65969413 : ℚ) / 288230376151711744⟩, ⟨(-26630715 : ℚ) / 144115188075855872, (213045707 : ℚ) / 1152921504606846976⟩, ⟨(-18952881 : ℚ) / 576460752303423488, (9476441 : ℚ) / 288230376151711744⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state23, box23⟩

end ABCFlow.Leg8Tangent.Q2
