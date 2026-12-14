/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State143
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box143 : Fin 2 → JetChecker.Box := ![![⟨(-931324231019 : ℚ) / 1152921504606846976, (931324233439 : ℚ) / 1152921504606846976⟩, ⟨(-117265717819 : ℚ) / 576460752303423488, (58632858935 : ℚ) / 288230376151711744⟩, ⟨(-206171959011 : ℚ) / 1152921504606846976, (12885747439 : ℚ) / 72057594037927936⟩], ![⟨(-633980513781 : ℚ) / 72057594037927936, (5071844108989 : ℚ) / 576460752303423488⟩, ⟨(-393935435501 : ℚ) / 288230376151711744, (98483858871 : ℚ) / 72057594037927936⟩, ⟨(-647531724231 : ℚ) / 576460752303423488, (647531724227 : ℚ) / 576460752303423488⟩]]

def state143 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state143, box143⟩

end ABCFlow.Leg6Tangent.Q1
