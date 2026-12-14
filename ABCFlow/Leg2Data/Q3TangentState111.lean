/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-19539486185 : ℚ) / 72057594037927936, (156315889483 : ℚ) / 576460752303423488⟩, ⟨(-358688356279 : ℚ) / 1152921504606846976, (179344178141 : ℚ) / 576460752303423488⟩, ⟨(-317146663005 : ℚ) / 1152921504606846976, (317146663019 : ℚ) / 1152921504606846976⟩], ![⟨(-619585440133 : ℚ) / 288230376151711744, (1239170879871 : ℚ) / 576460752303423488⟩, ⟨(-1271968191571 : ℚ) / 576460752303423488, (158996023947 : ℚ) / 72057594037927936⟩, ⟨(-1082658386675 : ℚ) / 576460752303423488, (541329193331 : ℚ) / 288230376151711744⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state111, box111⟩

end ABCFlow.Leg2Tangent.Q3
