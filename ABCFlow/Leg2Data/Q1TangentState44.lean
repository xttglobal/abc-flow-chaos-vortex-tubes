/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-106589591 : ℚ) / 1152921504606846976, (106589465 : ℚ) / 1152921504606846976⟩, ⟨(-5696123 : ℚ) / 288230376151711744, (22784483 : ℚ) / 1152921504606846976⟩, ⟨(-16396189 : ℚ) / 1152921504606846976, (16396191 : ℚ) / 1152921504606846976⟩], ![⟨(-12943506411 : ℚ) / 1152921504606846976, (12943506321 : ℚ) / 1152921504606846976⟩, ⟨(-659100041 : ℚ) / 576460752303423488, (1318200077 : ℚ) / 1152921504606846976⟩, ⟨(-560002227 : ℚ) / 1152921504606846976, (560002229 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state44, box44⟩

end ABCFlow.Leg2Tangent.Q1
