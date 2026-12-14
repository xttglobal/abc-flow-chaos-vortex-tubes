/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-1887306711 : ℚ) / 144115188075855872, (7549227021 : ℚ) / 576460752303423488⟩, ⟨(-4296169181 : ℚ) / 288230376151711744, (17184676731 : ℚ) / 1152921504606846976⟩, ⟨(-15505298915 : ℚ) / 1152921504606846976, (7752649457 : ℚ) / 576460752303423488⟩], ![⟨(-1620928821 : ℚ) / 9007199254740992, (103739444821 : ℚ) / 576460752303423488⟩, ⟨(-15943642377 : ℚ) / 144115188075855872, (31887284755 : ℚ) / 288230376151711744⟩, ⟨(-114442263717 : ℚ) / 1152921504606846976, (14305282965 : ℚ) / 144115188075855872⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state67, box67⟩

end ABCFlow.Leg8Tangent.Q3
