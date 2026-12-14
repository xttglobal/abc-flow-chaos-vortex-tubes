/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-168590102749 : ℚ) / 1152921504606846976, (168590103953 : ℚ) / 1152921504606846976⟩, ⟨(-15407444163 : ℚ) / 576460752303423488, (30814888589 : ℚ) / 1152921504606846976⟩, ⟨(-252953475 : ℚ) / 576460752303423488, (252953475 : ℚ) / 576460752303423488⟩], ![⟨(-2745090597531 : ℚ) / 1152921504606846976, (686272649081 : ℚ) / 288230376151711744⟩, ⟨(-122205912065 : ℚ) / 288230376151711744, (244411824043 : ℚ) / 576460752303423488⟩, ⟨(-1297658297 : ℚ) / 288230376151711744, (5190633187 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state110, box110⟩

end ABCFlow.Leg6Tangent.Q1
