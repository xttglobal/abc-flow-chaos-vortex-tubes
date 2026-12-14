/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-826257403461 : ℚ) / 1152921504606846976, (826257403179 : ℚ) / 1152921504606846976⟩, ⟨(-99729873443 : ℚ) / 144115188075855872, (797838987535 : ℚ) / 1152921504606846976⟩, ⟨(-454991051595 : ℚ) / 1152921504606846976, (113747762895 : ℚ) / 288230376151711744⟩], ![⟨(-5184300574551 : ℚ) / 1152921504606846976, (5184300576107 : ℚ) / 1152921504606846976⟩, ⟨(-4760005050887 : ℚ) / 1152921504606846976, (4760005050897 : ℚ) / 1152921504606846976⟩, ⟨(-665001670053 : ℚ) / 288230376151711744, (2660006680219 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state115, box115⟩

end ABCFlow.Leg8Tangent.Q0
