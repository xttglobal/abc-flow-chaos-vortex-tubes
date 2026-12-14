/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-789059 : ℚ) / 1152921504606846976, (98633 : ℚ) / 144115188075855872⟩, ⟨(-639881 : ℚ) / 1152921504606846976, (159965 : ℚ) / 288230376151711744⟩, ⟨(-126011 : ℚ) / 1152921504606846976, (63005 : ℚ) / 576460752303423488⟩], ![⟨(-110309239 : ℚ) / 576460752303423488, (220618485 : ℚ) / 1152921504606846976⟩, ⟨(-179084585 : ℚ) / 1152921504606846976, (89542295 : ℚ) / 576460752303423488⟩, ⟨(-16464437 : ℚ) / 576460752303423488, (8232219 : ℚ) / 288230376151711744⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state22, box22⟩

end ABCFlow.Leg4Tangent.Q3
