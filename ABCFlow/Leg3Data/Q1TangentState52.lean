/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-601660095 : ℚ) / 1152921504606846976, (601660639 : ℚ) / 1152921504606846976⟩, ⟨(-77740377 : ℚ) / 576460752303423488, (77740377 : ℚ) / 576460752303423488⟩, ⟨(-67765437 : ℚ) / 576460752303423488, (33882719 : ℚ) / 288230376151711744⟩], ![⟨(-49888949299 : ℚ) / 1152921504606846976, (49888949859 : ℚ) / 1152921504606846976⟩, ⟨(-91117087 : ℚ) / 36028797018963968, (728936697 : ℚ) / 288230376151711744⟩, ⟨(-126349999 : ℚ) / 72057594037927936, (126349999 : ℚ) / 72057594037927936⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state52, box52⟩

end ABCFlow.Leg3Tangent.Q1
