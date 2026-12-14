/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-437342567 : ℚ) / 1152921504606846976, (27333879 : ℚ) / 72057594037927936⟩, ⟨(-6203115 : ℚ) / 72057594037927936, (99249827 : ℚ) / 1152921504606846976⟩, ⟨(-88688697 : ℚ) / 1152921504606846976, (44344349 : ℚ) / 576460752303423488⟩], ![⟨(-20977349289 : ℚ) / 576460752303423488, (20977349173 : ℚ) / 576460752303423488⟩, ⟨(-1118256455 : ℚ) / 576460752303423488, (559128227 : ℚ) / 288230376151711744⟩, ⟨(-1473323041 : ℚ) / 1152921504606846976, (46041345 : ℚ) / 36028797018963968⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state51, box51⟩

end ABCFlow.Leg4Tangent.Q0
