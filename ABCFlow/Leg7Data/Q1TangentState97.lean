/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-1022799140749 : ℚ) / 1152921504606846976, (63924945711 : ℚ) / 72057594037927936⟩, ⟨(-60022932777 : ℚ) / 576460752303423488, (120045865559 : ℚ) / 1152921504606846976⟩, ⟨(-87967935843 : ℚ) / 1152921504606846976, (87967935837 : ℚ) / 1152921504606846976⟩], ![⟨(-8058090947179 : ℚ) / 1152921504606846976, (8058090948193 : ℚ) / 1152921504606846976⟩, ⟨(-220979350091 : ℚ) / 288230376151711744, (883917400357 : ℚ) / 1152921504606846976⟩, ⟨(-317892663595 : ℚ) / 576460752303423488, (317892663597 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state97, box97⟩

end ABCFlow.Leg7Tangent.Q1
