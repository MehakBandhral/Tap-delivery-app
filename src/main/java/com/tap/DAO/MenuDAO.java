package com.tap.DAO;

import java.util.List;
import com.tap.model.Menu;

public interface MenuDAO {

    List<Menu> getAllMenus();

    List<Menu> getMenuByRestaurantId(int restaurantId);

    Menu getMenu(int menuId);

    void addMenu(Menu menu);

    void updateMenu(Menu menu);

    void deleteMenu(int menuId);
}