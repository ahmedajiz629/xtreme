#include <iostream>
#include <string>
#include <vector>

using namespace std;

int main() {
    int T;
    cin >> T;
    
    while (T--) {
        int N, K;
        string S;
        cin >> N >> K >> S;
        
        // Difference array to track flip operations
        // diff[i] = number of flip operations starting at position i
        vector<int> diff(N + 1, 0);
        
        int flips = 0;
        int current_flips = 0; // Running sum of active flips affecting current position
        
        for (int i = 0; i < N; i++) {
            // Update current_flips: add flips starting at position i
            current_flips += diff[i];
            
            // Calculate actual state at position i after all flips
            char actual_state = S[i];
            if (current_flips % 2 == 1) {
                actual_state = (S[i] == 'H') ? 'S' : 'H';
            }
            
            // If current position is sad, we need to flip starting here
            if (actual_state == 'S') {
                // Check if we can flip K consecutive people starting from position i
                if (i + K > N) {
                    flips = -1;
                    break;
                }
                
                // Record flip operation in difference array
                diff[i]++;      // Start flip at position i
                diff[i + K]--;  // End flip after position i+K-1
                
                current_flips++; // This flip affects current position immediately
                flips++;
            }
        }
        
        cout << flips << endl;
    }
    
    return 0;
}