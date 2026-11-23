
.. _program_listing_file_include_sgpl_library_OpLibraryCoupler.hpp:

Program Listing for File OpLibraryCoupler.hpp
=============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_library_OpLibraryCoupler.hpp>` (``include/sgpl/library/OpLibraryCoupler.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_LIBRARY_OPLIBRARYCOUPLER_HPP_INCLUDE
   #define SGPL_LIBRARY_OPLIBRARYCOUPLER_HPP_INCLUDE
   
   #include <tuple>
   #include <utility>
   
   #include "OpLibrary.hpp"
   
   namespace sgpl {
   
   namespace internal {
   
   // adapted from https://stackoverflow.com/a/15418923
   template<typename> struct LibraryInstantiator;
   
   template<typename ...T>
   struct LibraryInstantiator<std::tuple<T...>> {
     using type = sgpl::OpLibrary<T...>;
   };
   
   } // namespace internal
   
   template<typename Library, typename... Ops>
   class OpLibraryCoupler
   : public internal::LibraryInstantiator< decltype(
     std::tuple_cat(
       std::declval<typename Library::parent_t>(),
       std::declval<std::tuple<Ops...>>()
     )
   ) >::type
   {};
   
   } //namespace sgpl
   
   #endif // #ifndef SGPL_LIBRARY_OPLIBRARYCOUPLER_HPP_INCLUDE
