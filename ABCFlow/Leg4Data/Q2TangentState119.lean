/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-711805740857 : ℚ) / 576460752303423488, (177951435223 : ℚ) / 144115188075855872⟩, ⟨(-473330730155 : ℚ) / 576460752303423488, (236665365077 : ℚ) / 288230376151711744⟩, ⟨(-96472937757 : ℚ) / 288230376151711744, (48236468879 : ℚ) / 144115188075855872⟩], ![⟨(-2459828615059 : ℚ) / 288230376151711744, (4919657230201 : ℚ) / 576460752303423488⟩, ⟨(-6334141458247 : ℚ) / 1152921504606846976, (3167070729117 : ℚ) / 576460752303423488⟩, ⟨(-633868456039 : ℚ) / 288230376151711744, (1267736912067 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state119, box119⟩

end ABCFlow.Leg4Tangent.Q2
