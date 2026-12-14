/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-142203569311 : ℚ) / 1152921504606846976, (142203568907 : ℚ) / 1152921504606846976⟩, ⟨(-16404897973 : ℚ) / 576460752303423488, (16404897967 : ℚ) / 576460752303423488⟩, ⟨(-415288287 : ℚ) / 1152921504606846976, (103822071 : ℚ) / 288230376151711744⟩], ![⟨(-1158634191431 : ℚ) / 576460752303423488, (2317268382765 : ℚ) / 1152921504606846976⟩, ⟨(-260836843899 : ℚ) / 576460752303423488, (65209210969 : ℚ) / 144115188075855872⟩, ⟨(-2307804767 : ℚ) / 576460752303423488, (1153902383 : ℚ) / 288230376151711744⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state109, box109⟩

end ABCFlow.Leg6Tangent.Q3
