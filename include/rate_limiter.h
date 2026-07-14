#ifndef RATE_LIMITER_H
#define RATE_LIMITER_H

void get_client_ip_addr(int client_fd, char *ip_addr);
int check_rate_limit(const char *ip_addr);

#endif // RATE_LIMITER_H
