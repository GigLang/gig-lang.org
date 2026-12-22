#include <assert.h>
#include <pthread.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

static int first(const uint8_t *p, size_t n) {
    // Reserve -1 for an empty batch.
    if (n == 0) return -1;
    return p[0];
}

static uint64_t sum(const uint8_t *p, size_t n) {
    uint64_t total = 0;
    // The caller supplies the length.
    for (size_t i = 0; i < n; i++) {
        total += p[i];
    }
    return total;
}

static int snapshot(const uint8_t *p, size_t n,
                    uint64_t *out) {
    if (n == 0) {
        *out = 0;
        return 0;
    }
    uint8_t *copy = malloc(n);
    if (!copy) return -1;
    memcpy(copy, p, n);
    *out = sum(copy, n);
    free(copy); // Last use was above.
    return 0;
}

struct Job {
    const uint8_t *data;
    size_t len;
    uint64_t result;
};

static void *worker(void *arg) {
    struct Job *job = arg;
    // Only this worker writes its result.
    job->result = sum(job->data, job->len);
    return NULL;
}

static void finish(pthread_t t) {
    // Stop if the join fails.
    if (pthread_join(t, NULL) != 0) abort();
}

static int accept_batch(struct Job *job, int valid) {
    pthread_t t;
    int err = pthread_create(&t, NULL, worker, job);
    if (err) return err;

    // Even a rejected batch needs a join.
    finish(t);
    if (!valid) return -1;
    return 0;
}

static int split(const uint8_t *p, size_t n,
                 uint64_t *out) {
    size_t mid = n / 2;
    struct Job a = {p, mid, 0};
    struct Job b = {p + mid, n - mid, 0};
    pthread_t left, right;

    int err = pthread_create(&left, NULL, worker, &a);
    if (err) return err;
    err = pthread_create(&right, NULL, worker, &b);
    // Always wait for the first thread.
    finish(left);
    if (err) return err;
    finish(right);
    *out = a.result + b.result;
    return 0;
}

int main(void) {
    const uint8_t data[] = {0, 10, 20, 30};
    uint64_t total = 0;
    assert(first(data, 0) == -1);
    assert(first(data, 4) == 0);
    assert(snapshot(data, 4, &total) == 0);
    assert(total == 60);

    struct Job job = {data, 4, 0};
    assert(accept_batch(&job, 1) == 0);
    assert(job.result == 60);
    assert(accept_batch(&job, 0) == -1);
    assert(split(data, 4, &total) == 0);
    assert(total == 60);
    return 0;
}
