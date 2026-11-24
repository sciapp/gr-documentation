GRM
===

GRM is the modular version of GR that also uses some functions from GR3. Because of this, it uses GR functions
internally while employing a variety of default values to create specific plots. GRM therefore uses a container
structure to create the initial figure, which can then be modified later. It is important to note that GRM uses a tree
structure for each figure, meaning that most functions operate on that structure. Currently, all functions are only
supported for C++.


.. toctree::

   container.rst
   tree.rst
   grm.rst
