/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-275841714657 : ℚ) / 1152921504606846976, (8620053539 : ℚ) / 36028797018963968⟩, ⟨(-241522609427 : ℚ) / 1152921504606846976, (30190326177 : ℚ) / 144115188075855872⟩, ⟨(-51155668457 : ℚ) / 288230376151711744, (25577834229 : ℚ) / 144115188075855872⟩], ![⟨(-150775946095 : ℚ) / 72057594037927936, (301551892209 : ℚ) / 144115188075855872⟩, ⟨(-1850652054965 : ℚ) / 1152921504606846976, (1850652054959 : ℚ) / 1152921504606846976⟩, ⟨(-744476339487 : ℚ) / 576460752303423488, (744476339487 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state109, box109⟩

end ABCFlow.Leg3Tangent.Q2
