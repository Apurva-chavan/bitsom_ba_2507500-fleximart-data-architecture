Section A: RDBMS Limitations

Relational databases struggle when products have highly variable attributes. Electronics require RAM, storage, and processor fields, while clothing requires size and color. Modeling this in RDBMS leads to sparse tables or complex joins. Frequent schema changes require ALTER TABLE operations, which are expensive. Storing nested customer reviews requires separate tables and joins, increasing query complexity and reducing performance.

Section B: MongoDB Benefits

MongoDB’s document model allows each product to store only relevant attributes using flexible schemas. Embedded documents allow reviews to be stored inside product documents, enabling faster reads. MongoDB supports horizontal scaling using sharding, making it ideal for growing product catalogs with high read volume.

Section C: Trade-offs

MongoDB lacks strong ACID guarantees across multiple documents, making it less suitable for complex financial transactions. It also does not enforce strict schemas, which can lead to inconsistent data if governance is weak.