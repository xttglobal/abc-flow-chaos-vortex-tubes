/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1466311745023 : ℚ) / 576460752303423488, (2932623488813 : ℚ) / 1152921504606846976⟩, ⟨(-997564631109 : ℚ) / 1152921504606846976, (997564631149 : ℚ) / 1152921504606846976⟩, ⟨(-86165247319 : ℚ) / 288230376151711744, (344660989305 : ℚ) / 1152921504606846976⟩], ![⟨(-9971653449637 : ℚ) / 576460752303423488, (4985826724705 : ℚ) / 288230376151711744⟩, ⟨(-6633885152009 : ℚ) / 1152921504606846976, (6633885151953 : ℚ) / 1152921504606846976⟩, ⟨(-2253527812665 : ℚ) / 1152921504606846976, (2253527812617 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state123, box123⟩

end ABCFlow.Leg4Tangent.Q0
