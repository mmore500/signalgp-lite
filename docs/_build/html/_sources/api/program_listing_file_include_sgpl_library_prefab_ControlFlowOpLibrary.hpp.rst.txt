
.. _program_listing_file_include_sgpl_library_prefab_ControlFlowOpLibrary.hpp:

Program Listing for File ControlFlowOpLibrary.hpp
=================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_library_prefab_ControlFlowOpLibrary.hpp>` (``include/sgpl/library/prefab/ControlFlowOpLibrary.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_LIBRARY_PREFAB_CONTROLFLOWOPLIBRARY_HPP_INCLUDE
   #define SGPL_LIBRARY_PREFAB_CONTROLFLOWOPLIBRARY_HPP_INCLUDE
   
   #include "../../operations/operations.hpp"
   
   #include "../OpLibrary.hpp"
   
   namespace sgpl {
   
   using ControlFlowOpLibrary = sgpl::OpLibrary<
     sgpl::global::Anchor,
     sgpl::global::JumpIf,
     sgpl::global::JumpIfNot,
     sgpl::global::RegulatorAdj<>,
     sgpl::global::RegulatorGet<>,
     sgpl::global::RegulatorSet<>,
     sgpl::local::Anchor,
     sgpl::local::JumpIf,
     sgpl::local::JumpIfNot,
     sgpl::local::RegulatorAdj,
     sgpl::local::RegulatorGet,
     sgpl::local::RegulatorSet
   >;
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_LIBRARY_PREFAB_CONTROLFLOWOPLIBRARY_HPP_INCLUDE
