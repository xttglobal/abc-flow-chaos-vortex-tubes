/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-355596371841 : ℚ) / 576460752303423488, (177798185861 : ℚ) / 288230376151711744⟩, ⟨(-82701837011 : ℚ) / 1152921504606846976, (10337729627 : ℚ) / 144115188075855872⟩, ⟨(-30817730753 : ℚ) / 576460752303423488, (61635461499 : ℚ) / 1152921504606846976⟩], ![⟨(-1425543532437 : ℚ) / 288230376151711744, (2851087065361 : ℚ) / 576460752303423488⟩, ⟨(-154086635385 : ℚ) / 288230376151711744, (308173270771 : ℚ) / 576460752303423488⟩, ⟨(-112772877943 : ℚ) / 288230376151711744, (14096609743 : ℚ) / 36028797018963968⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state96, box96⟩

end ABCFlow.N0ReturnTangent.Q0
