/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-39825325 : ℚ) / 576460752303423488, (9956341 : ℚ) / 144115188075855872⟩, ⟨(-1113935 : ℚ) / 72057594037927936, (2227871 : ℚ) / 144115188075855872⟩, ⟨(-6001111 : ℚ) / 576460752303423488, (12002223 : ℚ) / 1152921504606846976⟩], ![⟨(-10903304465 : ℚ) / 1152921504606846976, (10903304277 : ℚ) / 1152921504606846976⟩, ⟨(-318101851 : ℚ) / 288230376151711744, (1272407381 : ℚ) / 1152921504606846976⟩, ⟨(-15630103 : ℚ) / 36028797018963968, (250081647 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state43, box43⟩

end ABCFlow.Leg3Tangent.Q3
