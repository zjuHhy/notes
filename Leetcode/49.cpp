// class Solution {
// public:
//     vector<vector<string>> groupAnagrams(vector<string>& strs) {
//         vector<vector<string>> result;
//         vector<string> in;
//         //cout << strs.size() << endl;
//         if(strs.size() == 0){
//             return result;
//         } else if(strs.size() == 1){
//             in.push_back(strs.at(0));
//             result.push_back(in);
//             return result;
//         }
//         in = strs;
//         for(int i = 0; i < in.size(); i++){
//             vector<string> scp;
//             string lord = in.at(i);
//             scp.push_back(lord);
//             int size = lord.size();
//             if(size == 0) {
//                 int j = i+1;
//                 while(j < in.size()){
//                     string special = in.at(j);
//                     if(lord.empty() && special.empty()){
//                         scp.push_back(special);
//                         in.erase(in.begin()+j);
//                     }else{
//                         j++;
//                     }
//                 }
//                 result.push_back(scp);
//                 continue;
//             }else{
//                 // 提取字符
//                 char lord_char[size];
//                 for(int z = 0; z < size;z++){
//                     lord_char[z] = lord[z];
//                 }        
//                 // 遍历比较
//                 int j = i+1;
//                 while(j < in.size()){
//                     int sign = 0;
//                     string kid = in.at(j);
//                     if(size != kid.size()){
//                         j++;
//                         continue;
//                     }
//                     string kid_copy = kid;
//                     // 比较
//                     int z = 0;
//                     while(z < size){
//                         char zc = lord_char[z];
//                         if(kid_copy.find(zc) < kid_copy.size()){
//                             int pos = kid_copy.find_first_of(zc);
//                             kid_copy.erase(pos,1);
//                             z++;
//                         }else{
//                             sign = 1;
//                             break;
//                         }
//                     }
//                     if(sign == 0){
//                         scp.push_back(kid);
//                         in.erase(in.begin()+j);
//                     } else {
//                         j++;
//                     }   
//                 }
//                 result.push_back(scp);
//             }
//         }
//         return result;
//     }
// };

class Solution {
public:
    vector<vector<string>> groupAnagrams(vector<string>& strs) {
        // 哈希表：Key 为排序后的字符串，Value 为同一组的原始字符串列表
        unordered_map<string, vector<string>> mp;
        
        // 1. 遍历所有字符串
        for (const string& str : strs) {
            string key = str;
            // 对字符串内部进行排序，异位词排序后的结果必定相同
            sort(key.begin(), key.end());
            // 将原始字符串归类到对应的 Key 下
            mp[key].push_back(str);
        }
        
        vector<vector<string>> result;
        // 预分配内存，避免 vector 动态扩容带来的性能损耗
        result.reserve(mp.size()); 
        
        // 2. 遍历哈希表，将所有分组结果提取出来
        for (auto it = mp.begin(); it != mp.end(); ++it) {
            // it->second 就是存放在一起的字母异位词 vector
            result.push_back(it->second);
        }
        
        return result;
    }
};