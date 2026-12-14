/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2521192167103 : ℚ) / 576460752303423488, (5042384332237 : ℚ) / 1152921504606846976⟩, ⟨(-810695615191 : ℚ) / 1152921504606846976, (810695615225 : ℚ) / 1152921504606846976⟩, ⟨(-15202575659 : ℚ) / 72057594037927936, (121620605281 : ℚ) / 576460752303423488⟩], ![⟨(-34222776932393 : ℚ) / 1152921504606846976, (34222776931695 : ℚ) / 1152921504606846976⟩, ⟨(-1345296197589 : ℚ) / 288230376151711744, (5381184790307 : ℚ) / 1152921504606846976⟩, ⟨(-793435795301 : ℚ) / 576460752303423488, (1586871590569 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state127, box127⟩

end ABCFlow.Leg4Tangent.Q0
