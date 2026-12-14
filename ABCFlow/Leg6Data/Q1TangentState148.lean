/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State148
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box148 : Fin 2 → JetChecker.Box := ![![⟨(-1806013213025 : ℚ) / 1152921504606846976, (1806013217345 : ℚ) / 1152921504606846976⟩, ⟨(-141574476711 : ℚ) / 576460752303423488, (70787238375 : ℚ) / 288230376151711744⟩, ⟨(-36089989609 : ℚ) / 288230376151711744, (36089989611 : ℚ) / 288230376151711744⟩], ![⟨(-18972794102167 : ℚ) / 1152921504606846976, (2371599262211 : ℚ) / 144115188075855872⟩, ⟨(-460468265499 : ℚ) / 288230376151711744, (1841873061945 : ℚ) / 1152921504606846976⟩, ⟨(-112484105337 : ℚ) / 144115188075855872, (449936421345 : ℚ) / 576460752303423488⟩]]

def state148 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state148, box148⟩

end ABCFlow.Leg6Tangent.Q1
