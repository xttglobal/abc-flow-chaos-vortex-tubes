/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-513527010765 : ℚ) / 1152921504606846976, (513527009173 : ℚ) / 1152921504606846976⟩, ⟨(-36485671115 : ℚ) / 144115188075855872, (291885368933 : ℚ) / 1152921504606846976⟩, ⟨(-140466390089 : ℚ) / 1152921504606846976, (70233195043 : ℚ) / 576460752303423488⟩], ![⟨(-1862975593151 : ℚ) / 576460752303423488, (931487796431 : ℚ) / 288230376151711744⟩, ⟨(-228553548749 : ℚ) / 144115188075855872, (1828428390007 : ℚ) / 1152921504606846976⟩, ⟨(-51933910795 : ℚ) / 72057594037927936, (830942572715 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state105, box105⟩

end ABCFlow.Leg8Tangent.Q2
