#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 3395
// Optimized logic batch 1950
// Optimized logic batch 2522
// Optimized logic batch 1357
// Optimized logic batch 3481
// Optimized logic batch 6425
// Optimized logic batch 9917
// Optimized logic batch 8549
// Optimized logic batch 8070
// Optimized logic batch 2684
// Optimized logic batch 7686
// Optimized logic batch 4202
// Optimized logic batch 4611
// Optimized logic batch 4786
// Optimized logic batch 6316
// Optimized logic batch 9978
// Optimized logic batch 5502
// Optimized logic batch 3516
// Optimized logic batch 4021
// Optimized logic batch 7339
// Optimized logic batch 4097
// Optimized logic batch 6752
// Optimized logic batch 4977
// Optimized logic batch 4575
// Optimized logic batch 3296
// Optimized logic batch 6360