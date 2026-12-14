/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1785336789001 : ℚ) / 1152921504606846976, (1785336787435 : ℚ) / 1152921504606846976⟩, ⟨(-259436051753 : ℚ) / 288230376151711744, (129718025877 : ℚ) / 144115188075855872⟩, ⟨(-196768742111 : ℚ) / 576460752303423488, (196768742111 : ℚ) / 576460752303423488⟩], ![⟨(-3073442611211 : ℚ) / 288230376151711744, (12293770445843 : ℚ) / 1152921504606846976⟩, ⟨(-6951707461965 : ℚ) / 1152921504606846976, (1737926865491 : ℚ) / 288230376151711744⟩, ⟨(-2590404372465 : ℚ) / 1152921504606846976, (2590404372459 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state120, box120⟩

end ABCFlow.Leg4Tangent.Q3
