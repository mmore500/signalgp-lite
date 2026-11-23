
.. _program_listing_file_include_sgpl_introspection_enumerate_module_ids.hpp:

Program Listing for File enumerate_module_ids.hpp
=================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_enumerate_module_ids.hpp>` (``include/sgpl/introspection/enumerate_module_ids.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_ENUMERATE_MODULE_IDS_HPP_INCLUDE
   #define SGPL_INTROSPECTION_ENUMERATE_MODULE_IDS_HPP_INCLUDE
   
   #include <algorithm>
   #include <cassert>
   #include <iterator>
   #include <vector>
   
   #include "../../../third-party/conduit/include/uitsl/algorithm/for_each.hpp"
   
   #include "../program/GlobalAnchorIterator.hpp"
   #include "../program/Program.hpp"
   #include "../utility/CountingIterator.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   std::vector<size_t> enumerate_module_ids( const sgpl::Program<Spec>& program ) {
   
     std::vector< size_t > res;
   
     if ( program.empty() ) return res;
   
     uitsl::for_each(
       std::next( sgpl::GlobalAnchorIterator<Spec>::make_begin( program ) ),
       sgpl::GlobalAnchorIterator<Spec>::make_end( program ),
       sgpl::GlobalAnchorIterator<Spec>::make_begin( program ),
       sgpl::CountingIterator{},
       [&res](
         const auto& module_back,
         const auto& module_front,
         const size_t module_idx
       ) {
         const size_t module_length = std::distance(&module_front, &module_back);
         std::fill_n( std::back_inserter( res ), module_length, module_idx );
       }
     );
   
     // fill in last module
     res.resize( program.size() , res.size() ? res.back() + 1 : 0 );
   
     assert( res.size() == program.size() );
   
     return res;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_ENUMERATE_MODULE_IDS_HPP_INCLUDE
