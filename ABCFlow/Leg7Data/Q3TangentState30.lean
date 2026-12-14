/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4806891 : ℚ) / 1152921504606846976, (4806887 : ℚ) / 1152921504606846976⟩, ⟨(-855341 : ℚ) / 288230376151711744, (1710679 : ℚ) / 576460752303423488⟩, ⟨(-211077 : ℚ) / 288230376151711744, (211077 : ℚ) / 288230376151711744⟩], ![⟨(-476551139 : ℚ) / 576460752303423488, (953102297 : ℚ) / 1152921504606846976⟩, ⟨(-650340153 : ℚ) / 1152921504606846976, (325170083 : ℚ) / 576460752303423488⟩, ⟨(-126345359 : ℚ) / 1152921504606846976, (7896585 : ℚ) / 72057594037927936⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state30, box30⟩

end ABCFlow.Leg7Tangent.Q3
