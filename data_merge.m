function merge_by_name_1()
    % ===== 配置 =====
    file1 = "D:\myWorkSpace\1\1.xlsx";   % 数据来源
    file2 = "D:\myWorkSpace\1\2.xlsx";   % 匹配项（第一列为姓名），结果直接写回此文件

    % ===== 读取数据 =====
    data1 = readtable(file1);
    data2 = readtable(file2);

    % 文件1后3列
    last3 = data1{:, end-2:end};
    names1 = string(data1{:, 1});
    names2 = string(data2{:, 1});

    % 部门映射表
    dept_map = {"综合事务部", "人力资源部", "社团事务部", "社团发展部", "媒体部", ...
                "宣传部", "新媒体工作室", "数字媒体部", "文艺拓展部"};

    % ===== 按姓名匹配并追加 =====
    new_col1 = cell(size(data2, 1), 1);
    new_col2 = cell(size(data2, 1), 1);
    new_col3 = cell(size(data2, 1), 1);

    for i = 1:size(data2, 1)
        idx = find(names1 == names2(i), 1);
        if ~isempty(idx)
            new_col1{i} = last3(idx, 1);
            new_col2{i} = last3(idx, 2);
            dept_num = last3(idx, 3);
            if dept_num >= 1 && dept_num <= 9
                new_col3{i} = dept_map{dept_num};
            else
                new_col3{i} = "";
            end
        end
    end

    % 追加到文件2
    data2.(data1.Properties.VariableNames{end-2}) = new_col1;
    data2.(data1.Properties.VariableNames{end-1}) = new_col2;
    data2.(data1.Properties.VariableNames{end})   = new_col3;

    % ===== 导出 =====
    writetable(data2, file2);
    fprintf('完成！已直接更新 %s\n', file2);
end

