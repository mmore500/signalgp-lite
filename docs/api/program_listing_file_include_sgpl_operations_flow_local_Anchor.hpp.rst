
.. _program_listing_file_include_sgpl_operations_flow_local_Anchor.hpp:

Program Listing for File Anchor.hpp
===================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_flow_local_Anchor.hpp>` (``include/sgpl/operations/flow_local/Anchor.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_FLOW_LOCAL_ANCHOR_HPP_INCLUDE
   #define SGPL_OPERATIONS_FLOW_LOCAL_ANCHOR_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/hash_namify.hpp"
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   namespace local {
   
   struct Anchor {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>&,
       const sgpl::Instruction<Spec>&,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept { ; }
   
     static std::string name() { return "Local Anchor"; }
   
     static size_t prevalence() { return 20; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "summary", "register a local jump-to destination" },
         { "tag bits", uit_emp::to_string( inst.tag ) },
         { "tag moniker", uit_emp::hash_namify( std::hash< tag_t >{}( inst.tag ) ) },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "anchor",
         "local anchor",
         "flow",
         "intrinsic",
         "op",
       };
     }
   
   };
   
   } // namespace local
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_FLOW_LOCAL_ANCHOR_HPP_INCLUDE
