/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State171
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box171 : Fin 2 → JetChecker.Box := ![![⟨(-414098448287 : ℚ) / 288230376151711744, (414098448983 : ℚ) / 288230376151711744⟩, ⟨(-594430301025 : ℚ) / 576460752303423488, (594430301069 : ℚ) / 576460752303423488⟩, ⟨(-1140584985675 : ℚ) / 1152921504606846976, (285146246423 : ℚ) / 288230376151711744⟩], ![⟨(-3672654462345 : ℚ) / 288230376151711744, (14690617846501 : ℚ) / 1152921504606846976⟩, ⟨(-3144397727345 : ℚ) / 576460752303423488, (1572198863659 : ℚ) / 288230376151711744⟩, ⟨(-5611456462281 : ℚ) / 1152921504606846976, (701432057783 : ℚ) / 144115188075855872⟩]]

def state171 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state171, box171⟩

end ABCFlow.Leg6Tangent.Q1
