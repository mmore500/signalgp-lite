
.. _program_listing_file_include_sgpl_operations_flow_global_Anchor.hpp:

Program Listing for File Anchor.hpp
===================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_flow_global_Anchor.hpp>` (``include/sgpl/operations/flow_global/Anchor.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_ANCHOR_HPP_INCLUDE
   #define SGPL_OPERATIONS_FLOW_GLOBAL_ANCHOR_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/hash_namify.hpp"
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   namespace global {
   
   struct Anchor {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>&,
       const sgpl::Program<Spec>& program,
       typename Spec::peripheral_t& peripheral
     ) noexcept {
       // when launching a new core, local anchors won't be present
       // when reaching a global anchor
       // without encountering local anchors yet,
       // local anchors will also still be empty
       if ( core.HasLocalAnchors() ) core.Terminate();
       else core.LoadLocalAnchors( program );
     }
   
     static std::string name() { return "Global Anchor"; }
   
     static size_t prevalence() { return 15; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "summary", "register a global jump-to destination, maybe terminate" },
         { "tag bits", uit_emp::to_string( inst.tag ) },
         { "tag moniker", uit_emp::hash_namify( std::hash< tag_t >{}( inst.tag ) ) },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "anchor",
         "global anchor",
         "flow",
         "global flow",
         "intrinsic",
         "op",
       };
     }
   
   };
   
   } // namespace global
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_FLOW_GLOBAL_ANCHOR_HPP_INCLUDE
