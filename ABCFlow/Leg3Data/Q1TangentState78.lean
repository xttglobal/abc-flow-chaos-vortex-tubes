/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-53980492975 : ℚ) / 1152921504606846976, (53980493443 : ℚ) / 1152921504606846976⟩, ⟨(-7497922001 : ℚ) / 288230376151711744, (7497922001 : ℚ) / 288230376151711744⟩, ⟨(-337030841 : ℚ) / 9007199254740992, (21569973825 : ℚ) / 576460752303423488⟩], ![⟨(-8175525581 : ℚ) / 18014398509481984, (261616818833 : ℚ) / 576460752303423488⟩, ⟨(-4210259955 : ℚ) / 18014398509481984, (269456637121 : ℚ) / 1152921504606846976⟩, ⟨(-193018362381 : ℚ) / 576460752303423488, (193018362381 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state78, box78⟩

end ABCFlow.Leg3Tangent.Q1
