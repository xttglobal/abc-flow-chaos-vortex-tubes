/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-4371413447 : ℚ) / 576460752303423488, (2185706943 : ℚ) / 288230376151711744⟩, ⟨(-7174444491 : ℚ) / 1152921504606846976, (448402781 : ℚ) / 72057594037927936⟩, ⟨(-6863821967 : ℚ) / 1152921504606846976, (1715955491 : ℚ) / 288230376151711744⟩], ![⟨(-203951067931 : ℚ) / 1152921504606846976, (50987766457 : ℚ) / 288230376151711744⟩, ⟨(-68724511495 : ℚ) / 1152921504606846976, (34362255741 : ℚ) / 576460752303423488⟩, ⟨(-16331637181 : ℚ) / 288230376151711744, (65326548719 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state64, box64⟩

end ABCFlow.Leg3Tangent.Q3
