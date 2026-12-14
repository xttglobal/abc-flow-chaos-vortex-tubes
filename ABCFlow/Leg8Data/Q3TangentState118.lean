/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1807545613711 : ℚ) / 1152921504606846976, (903772806979 : ℚ) / 576460752303423488⟩, ⟨(-284551545539 : ℚ) / 288230376151711744, (1138206182119 : ℚ) / 1152921504606846976⟩, ⟨(-442613264563 : ℚ) / 1152921504606846976, (110653316133 : ℚ) / 288230376151711744⟩], ![⟨(-11078757783299 : ℚ) / 1152921504606846976, (11078757783585 : ℚ) / 1152921504606846976⟩, ⟨(-849822736249 : ℚ) / 144115188075855872, (6798581890027 : ℚ) / 1152921504606846976⟩, ⟨(-649956467961 : ℚ) / 288230376151711744, (2599825871865 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state118, box118⟩

end ABCFlow.Leg8Tangent.Q3
