/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State144
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box144 : Fin 2 → JetChecker.Box := ![![⟨(-133635413851 : ℚ) / 144115188075855872, (1069083313533 : ℚ) / 1152921504606846976⟩, ⟨(-63694959283 : ℚ) / 288230376151711744, (63694959307 : ℚ) / 288230376151711744⟩, ⟨(-97821685309 : ℚ) / 576460752303423488, (97821685315 : ℚ) / 576460752303423488⟩], ![⟨(-5772777063545 : ℚ) / 576460752303423488, (5772777062129 : ℚ) / 576460752303423488⟩, ⟨(-1695295940063 : ℚ) / 1152921504606846976, (1695295939999 : ℚ) / 1152921504606846976⟩, ⟨(-614157997043 : ℚ) / 576460752303423488, (614157997039 : ℚ) / 576460752303423488⟩]]

def state144 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state144, box144⟩

end ABCFlow.Leg6Tangent.Q1
