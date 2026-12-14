/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-150607107561 : ℚ) / 576460752303423488, (150607107565 : ℚ) / 576460752303423488⟩, ⟨(-269725271859 : ℚ) / 1152921504606846976, (16857829491 : ℚ) / 72057594037927936⟩, ⟨(-232273558743 : ℚ) / 1152921504606846976, (232273558753 : ℚ) / 1152921504606846976⟩], ![⟨(-2463571346053 : ℚ) / 1152921504606846976, (1231785672545 : ℚ) / 576460752303423488⟩, ⟨(-1939045355637 : ℚ) / 1152921504606846976, (484761338913 : ℚ) / 288230376151711744⟩, ⟨(-1587022585623 : ℚ) / 1152921504606846976, (1587022585605 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state109, box109⟩

end ABCFlow.Leg2Tangent.Q3
