/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-2905483461 : ℚ) / 576460752303423488, (1452741727 : ℚ) / 288230376151711744⟩, ⟨(-1571087885 : ℚ) / 288230376151711744, (3142175797 : ℚ) / 576460752303423488⟩, ⟨(-855476459 : ℚ) / 1152921504606846976, (427738225 : ℚ) / 576460752303423488⟩], ![⟨(-108204411541 : ℚ) / 1152921504606846976, (27051102861 : ℚ) / 288230376151711744⟩, ⟨(-100427299083 : ℚ) / 1152921504606846976, (12553412381 : ℚ) / 144115188075855872⟩, ⟨(-13711450127 : ℚ) / 1152921504606846976, (1713931267 : ℚ) / 144115188075855872⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state88, box88⟩

end ABCFlow.Leg6Tangent.Q1
