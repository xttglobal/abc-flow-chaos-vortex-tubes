/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-65869 : ℚ) / 1152921504606846976, (65869 : ℚ) / 1152921504606846976⟩, ⟨(-32843 : ℚ) / 576460752303423488, (65689 : ℚ) / 1152921504606846976⟩, ⟨(-23651 : ℚ) / 576460752303423488, (11825 : ℚ) / 288230376151711744⟩], ![⟨(-16400713 : ℚ) / 1152921504606846976, (16400711 : ℚ) / 1152921504606846976⟩, ⟨(-16444629 : ℚ) / 1152921504606846976, (8222313 : ℚ) / 576460752303423488⟩, ⟨(-1483097 : ℚ) / 144115188075855872, (11864777 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state8, box8⟩

end ABCFlow.Leg2Tangent.Q3
