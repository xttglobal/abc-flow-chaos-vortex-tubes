/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-1467037485723 : ℚ) / 288230376151711744, (2934074970307 : ℚ) / 576460752303423488⟩, ⟨(-754496680281 : ℚ) / 1152921504606846976, (94312085039 : ℚ) / 144115188075855872⟩, ⟨(-13172200733 : ℚ) / 72057594037927936, (210755211743 : ℚ) / 1152921504606846976⟩], ![⟨(-19908766774281 : ℚ) / 576460752303423488, (19908766773879 : ℚ) / 576460752303423488⟩, ⟨(-5004646783477 : ℚ) / 1152921504606846976, (625580847929 : ℚ) / 144115188075855872⟩, ⟨(-686602595253 : ℚ) / 576460752303423488, (1373205190477 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state129, box129⟩

end ABCFlow.Leg4Tangent.Q0
