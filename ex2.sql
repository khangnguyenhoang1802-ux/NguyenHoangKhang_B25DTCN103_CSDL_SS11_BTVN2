      
-- nhập số âm cho mã vật tư 10 (khẩu trang y tế n95)
call addinventory(10, -500);

drop procedure if exists addinventory;	

delimiter //

create procedure addinventory(in p_item_id int, in p_quantity int)
begin
    -- quy tắc hệ thống: số lượng nhập kho bắt buộc phải lớn hơn 0
    if p_quantity > 0 then
        update inventory
        set stock_quantity = stock_quantity + p_quantity
        where item_id = p_item_id;
    else
        -- (tùy chọn) có thể xuất thông báo lỗi nếu cần
        select 'lỗi: số lượng nhập kho phải lớn hơn 0' as error_message;
    end if;
end //

delimiter ;

    