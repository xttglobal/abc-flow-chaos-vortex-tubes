/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepOneEndpoints
import ABCFlow.KAMCoreIIJetStepOneRecurrences
set_option autoImplicit false
namespace ABCFlow.KAMCoreIIJetStepOne
open KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent1_0_valid,tangent1_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro i
  exact ⟨h00_included i,h01_included i,h11_included i,k000_included i,
    k001_included i,k011_included i,k111_included i⟩

end ABCFlow.KAMCoreIIJetStepOne
