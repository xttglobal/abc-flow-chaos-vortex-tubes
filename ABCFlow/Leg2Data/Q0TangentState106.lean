/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-353219196395 : ℚ) / 1152921504606846976, (353219195831 : ℚ) / 1152921504606846976⟩, ⟨(-231155496573 : ℚ) / 1152921504606846976, (231155496559 : ℚ) / 1152921504606846976⟩, ⟨(-16060985315 : ℚ) / 144115188075855872, (32121970631 : ℚ) / 288230376151711744⟩], ![⟨(-369724357623 : ℚ) / 144115188075855872, (1478897430695 : ℚ) / 576460752303423488⟩, ⟨(-1669762230327 : ℚ) / 1152921504606846976, (1669762230287 : ℚ) / 1152921504606846976⟩, ⟨(-876592604361 : ℚ) / 1152921504606846976, (438296302187 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state106, box106⟩

end ABCFlow.Leg2Tangent.Q0
