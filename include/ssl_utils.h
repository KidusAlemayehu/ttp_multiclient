#ifndef SSL_UTILS_H
#define SSL_UTILS_H

#include <openssl/ssl.h>

SSL_CTX* create_ssl_ctx(const char* cert_file, const char* key_file);

#endif // SSL_UTILS_H
