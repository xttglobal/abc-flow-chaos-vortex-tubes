/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-147065487501 : ℚ) / 576460752303423488, (147065488227 : ℚ) / 576460752303423488⟩, ⟨(-62507145075 : ℚ) / 1152921504606846976, (3906696567 : ℚ) / 72057594037927936⟩, ⟨(-2371649113 : ℚ) / 72057594037927936, (37946385811 : ℚ) / 1152921504606846976⟩], ![⟨(-688685965799 : ℚ) / 288230376151711744, (344342983087 : ℚ) / 144115188075855872⟩, ⟨(-278958989425 : ℚ) / 576460752303423488, (139479494713 : ℚ) / 288230376151711744⟩, ⟨(-338011348319 : ℚ) / 1152921504606846976, (338011348319 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state89, box89⟩

end ABCFlow.Leg3Tangent.Q1
