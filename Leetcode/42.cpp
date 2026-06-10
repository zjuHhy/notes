// class Solution {
// public:
//     int trap(vector<int>& height) {
//         int n = height.size();
//         int l = 0;
//         int r = 0;
//         int l_height;
//         int r_height;
//         int sum = 0;
//         while(l<n){
//             if(height[l]){
//                 break;
//             }else{
//                 l++;
//             }
//         }
//         int begin = l;
//         if(l == n-1) return 0;
//         r = l+1;
//         int width;
//         int sign = 0;
//         int m = 0;
//         while(l<n){
//             l_height = height[l];
//             if(l==n-1){
//                 sum += l_height;
//                 break;
//             }
//             r_height = height[r];
//             width = r-l;
//             if(r_height >= l_height){
//                 sum += l_height * width;
//                 l = r;
//                 r++;
//             }else{
//                 while(r<n){
//                     if(height[r] >= height[l]){
//                         sign = 1;
//                         break;
//                     }else{
//                         r++;
//                     }
//                 }
//                 if(!sign){
//                     sum += l_height;
//                     if(l < n-1){
//                         m = l+1;
//                         for(int i = l+1;i<n;i++){
//                             if(height[m] < height[i]){
//                                 m = i;
//                             }
//                         }
//                         sum += (m-l-1) * height[m];
//                         l = m;
//                         r = m;
//                     }else{
//                         l++;
//                         r=l;
//                     }
//                 }else{
//                     sign = 0;
//                 }
//             }
//         }
//         for(int i = begin; i<n ; i++){
//             sum-=height[i];
//         }
//         return sum;
//     }
// };
#include <vector>

class Solution {
public:
    int trap(vector<int>& height) {
        int n = height.size();
        if (n == 0) {
            return 0;
        }
        vector<int> leftMax(n);
        leftMax[0] = height[0];
        for (int i = 1; i < n; ++i) {
            leftMax[i] = max(leftMax[i - 1], height[i]);
        }

        vector<int> rightMax(n);
        rightMax[n - 1] = height[n - 1];
        for (int i = n - 2; i >= 0; --i) {
            rightMax[i] = max(rightMax[i + 1], height[i]);
        }

        int ans = 0;
        for (int i = 0; i < n; ++i) {
            ans += min(leftMax[i], rightMax[i]) - height[i];
        }
        return ans;
    }
};