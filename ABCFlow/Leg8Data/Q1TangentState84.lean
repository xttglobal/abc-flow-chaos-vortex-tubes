/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-208636366407 : ℚ) / 1152921504606846976, (104318183257 : ℚ) / 576460752303423488⟩, ⟨(-19816449059 : ℚ) / 288230376151711744, (19816449059 : ℚ) / 288230376151711744⟩, ⟨(-72462377245 : ℚ) / 1152921504606846976, (72462377249 : ℚ) / 1152921504606846976⟩], ![⟨(-197509095429 : ℚ) / 144115188075855872, (98754547759 : ℚ) / 72057594037927936⟩, ⟨(-286488385003 : ℚ) / 576460752303423488, (143244192497 : ℚ) / 288230376151711744⟩, ⟨(-65404052647 : ℚ) / 144115188075855872, (523232421193 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state84, box84⟩

end ABCFlow.Leg8Tangent.Q1
