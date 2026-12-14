/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-165341621423 : ℚ) / 576460752303423488, (165341622087 : ℚ) / 576460752303423488⟩, ⟨(-105243505595 : ℚ) / 576460752303423488, (105243505595 : ℚ) / 576460752303423488⟩, ⟨(-113874318475 : ℚ) / 1152921504606846976, (7117144905 : ℚ) / 72057594037927936⟩], ![⟨(-1482879330619 : ℚ) / 576460752303423488, (741439665653 : ℚ) / 288230376151711744⟩, ⟨(-1625305902477 : ℚ) / 1152921504606846976, (1625305902471 : ℚ) / 1152921504606846976⟩, ⟨(-415208020247 : ℚ) / 576460752303423488, (415208020249 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state106, box106⟩

end ABCFlow.Leg3Tangent.Q1
