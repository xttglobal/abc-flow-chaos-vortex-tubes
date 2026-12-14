/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-61235 : ℚ) / 1152921504606846976, (30619 : ℚ) / 576460752303423488⟩, ⟨(-30535 : ℚ) / 576460752303423488, (15267 : ℚ) / 288230376151711744⟩, ⟨(-21991 : ℚ) / 576460752303423488, (21991 : ℚ) / 576460752303423488⟩], ![⟨(-1023873 : ℚ) / 72057594037927936, (16381969 : ℚ) / 1152921504606846976⟩, ⟨(-4106119 : ℚ) / 288230376151711744, (8212239 : ℚ) / 576460752303423488⟩, ⟨(-11852511 : ℚ) / 1152921504606846976, (370391 : ℚ) / 36028797018963968⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state8, box8⟩

end ABCFlow.Leg3Tangent.Q1
