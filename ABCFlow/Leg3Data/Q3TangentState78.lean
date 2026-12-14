/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-6802197091 : ℚ) / 144115188075855872, (13604394253 : ℚ) / 288230376151711744⟩, ⟨(-30317193571 : ℚ) / 1152921504606846976, (30317193577 : ℚ) / 1152921504606846976⟩, ⟨(-43526803575 : ℚ) / 1152921504606846976, (21763401783 : ℚ) / 576460752303423488⟩], ![⟨(-528490250691 : ℚ) / 1152921504606846976, (264245124995 : ℚ) / 576460752303423488⟩, ⟨(-273051792259 : ℚ) / 1152921504606846976, (273051792249 : ℚ) / 1152921504606846976⟩, ⟨(-195231832947 : ℚ) / 576460752303423488, (97615916469 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state78, box78⟩

end ABCFlow.Leg3Tangent.Q3
