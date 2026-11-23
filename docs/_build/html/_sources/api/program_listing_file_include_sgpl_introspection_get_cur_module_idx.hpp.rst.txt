
.. _program_listing_file_include_sgpl_introspection_get_cur_module_idx.hpp:

Program Listing for File get_cur_module_idx.hpp
===============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_get_cur_module_idx.hpp>` (``include/sgpl/introspection/get_cur_module_idx.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_GET_CUR_MODULE_IDX_HPP_INCLUDE
   #define SGPL_INTROSPECTION_GET_CUR_MODULE_IDX_HPP_INCLUDE
   
   #include <iterator>
   
   #include "../hardware/Core.hpp"
   #include "../program/GlobalAnchorIterator.hpp"
   #include "../program/Program.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   size_t get_cur_module_idx(
     const sgpl::Core<Spec>& core,
     const sgpl::Program<Spec>& program
   ) {
   
     if ( core.HasTerminated() ) return std::numeric_limits<size_t>::max();
   
     size_t res{};
   
     for (
       auto it = sgpl::GlobalAnchorIterator<Spec>::make_begin( program );
       std::distance(std::begin( program ), it.begin()) < core.GetProgramCounter();
       ++it
     ) ++res;
   
     return res;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_GET_CUR_MODULE_IDX_HPP_INCLUDE
