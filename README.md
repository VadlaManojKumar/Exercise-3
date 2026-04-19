## Image Size Comparison

Single-stage image:
- Size: ~96MB
- Contains Node.js + build dependencies

Multi-stage image:
- Size: ~92MB (base nginx image)
- Content size: ~26MB

## Conclusion
Multi-stage build removes unnecessary dependencies like Node.js and node_modules, keeping only the production-ready files. This significantly reduces the application footprint.